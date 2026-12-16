open Typedtree
open Cmt_format
open Deps

let iter_on_parts (it : Tast_iterator.iterator) = function
  | Partial_structure s -> it.structure it s
  | Partial_structure_item s -> it.structure_item it s
  | Partial_expression e -> it.expr it e
  | Partial_pattern (_category, p) -> it.pat it p
  | Partial_class_expr ce -> it.class_expr it ce
  | Partial_signature s -> it.signature it s
  | Partial_signature_item s -> it.signature_item it s
  | Partial_module_type s -> it.module_type it s

let iter_on_annots (it : Tast_iterator.iterator) = function
  | Implementation s -> it.structure it s
  | Interface s -> it.signature it s
  | Packed _ -> ()
  | Partial_implementation array -> Array.iter (iter_on_parts it) array
  | Partial_interface array -> Array.iter (iter_on_parts it) array

type t = (Src.t * Dst.t list) list

let rec string_of_longident =
  let open Location in
  function
  | Longident.Lident s -> s
  | Ldot (p, s) -> Printf.sprintf "%s.%s" (string_of_longident p.txt) s.txt
  | Lapply (a, b) ->
      Printf.sprintf "%s(%s)"
        (string_of_longident a.txt)
        (string_of_longident b.txt)

let uids_of_value_binding vb =
  List.map
    (fun (_, name_loc, _, uid) -> Src.Value (uid, name_loc))
    (let_bound_idents_full [ vb ])

(** Detect local uids (eg. function arguments, [let .. in ..], etc..) to filter
    out of the dependency graph. This removes dependencies within functions and
    make the graph smaller. *)
module Local_decls = struct
  module Tbl = Shape.Uid.Tbl

  type t = {
    declared : unit Tbl.t;  (** Top-level bindings. *)
    bound : unit Tbl.t;  (** All bindings. *)
    mutable idents : Ident.Set.t;  (** Ident that don't have a uid. *)
  }

  let create () =
    {
      declared = Tbl.create 64;
      bound = Tbl.create 512;
      idents = Ident.Set.empty;
    }

  let declare t = function
    | Src.Value (uid, _) -> Tbl.replace t.declared uid ()
    | Everything -> ()

  let bind t uid = Tbl.replace t.bound uid ()

  (** For loop indexes don't have a uid. They are bound when an occurence is
      found with {!resolve_ident}. *)
  let bind_ident t id = t.idents <- Ident.Set.add id t.idents

  let resolve_ident t path uid =
    match path with
    | Path.Pident id when Ident.Set.mem id t.idents -> bind t uid
    | _ -> ()

  (** Whether the uid can be removed from the graph. *)
  let is_local t = function
    | Dst.Value { uid; _ } ->
        (* Don't just check the absence in [t.declared] to avoid false
           negatives. *)
        Tbl.mem t.bound uid && not (Tbl.mem t.declared uid)
    | _ -> false

  let filter_local t deps =
    List.filter_map
      (fun (src, dsts) ->
        match (src, List.filter (fun d -> not (is_local t d)) dsts) with
        | Src.Everything, [] -> None
        | src, dsts -> Some (src, dsts))
      deps
end

module Traverse = struct
  type elem = Occur of Dst.t | Scope of Src.t list * elem list
  type t = elem list ref

  let create () : t = ref []
  let add t dst = t := Occur dst :: !t

  let nested t srcs f =
    let parent = !t in
    t := [];
    f ();
    t := Scope (srcs, List.rev !t) :: parent

  let to_deps t local_decls =
    (* Occurrences and local scopes. *)
    let rec loop_nested dsts elems =
      List.fold_left
        (fun dsts -> function
          | Occur dst -> dst :: dsts
          | Scope (_, elems) -> loop_nested dsts elems)
        dsts elems
    in
    (* Toplevel scope. *)
    let rec loop_toplevel dsts acc = function
      | [] -> (
          match dsts with [] -> acc | _ -> (Src.Everything, dsts) :: acc)
      | Occur dst :: tl -> loop_toplevel (dst :: dsts) acc tl
      | Scope ([], elems) :: tl -> loop_toplevel dsts acc (elems @ tl)
      | Scope (srcs, elems) :: tl ->
          List.iter (Local_decls.declare local_decls) srcs;
          let childs = loop_nested [] elems in
          let acc =
            List.fold_left (fun acc src -> (src, childs) :: acc) acc srcs
          in
          loop_toplevel dsts acc tl
    in
    Local_decls.filter_local local_decls (loop_toplevel [] [] !t)
end

let traverse_cmt cmt =
  let traverse = Traverse.create () in
  let local_decls = Local_decls.create () in
  let lid_string (lid : Longident.t Location.loc) =
    { lid with Location.txt = string_of_longident lid.txt }
  in
  let iter = Tast_iterator.default_iterator in
  let iter =
    {
      iter with
      expr =
        (fun sub e ->
          (match e.exp_desc with
          | Texp_ident (path, lid, vd) ->
              Local_decls.resolve_ident local_decls path vd.val_uid;
              Traverse.add traverse
                (Dst.Value { uid = vd.val_uid; lid = lid_string lid })
          | Texp_for (id, _, _, _, _, _) ->
              Local_decls.bind_ident local_decls id
          | _ -> ());
          iter.expr sub e);
      binding_op =
        (fun sub bop ->
          Traverse.add traverse
            (Dst.Value { uid = bop.bop_op_val.val_uid; lid = bop.bop_op_name });
          iter.binding_op sub bop);
      module_expr =
        (fun sub me ->
          (match me.mod_desc with
          | Tmod_ident (path, lid) ->
              Traverse.add traverse (Dst.Module { path; lid = lid_string lid })
          | _ -> ());
          iter.module_expr sub me);
      value_binding =
        (fun sub vb ->
          Traverse.nested traverse (uids_of_value_binding vb) (fun () ->
              iter.value_binding sub vb));
      pat =
        (fun (type k) sub (p : k general_pattern) ->
          (match p.pat_desc with
          | Tpat_var (_, _, uid) | Tpat_alias (_, _, _, uid, _) ->
              Local_decls.bind local_decls uid
          | _ -> ());
          iter.pat sub p);
      value_description =
        (fun sub vd ->
          let src = Src.Value (vd.val_val.val_uid, vd.val_name) in
          Local_decls.bind local_decls vd.val_val.val_uid;
          Traverse.nested traverse [ src ] (fun () -> ());
          iter.value_description sub vd);
    }
  in
  iter_on_annots iter cmt.cmt_annots;
  Traverse.to_deps traverse local_decls

let pp ppf t =
  List.iter
    (fun (src, dsts) ->
      Format.fprintf ppf "%a: %a@\n" Src.pp src (pp_list Dst.pp) dsts)
    t
