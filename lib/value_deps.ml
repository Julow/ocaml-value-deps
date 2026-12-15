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

  let to_deps t =
    let rec loop dsts acc elems =
      List.fold_left
        (fun (dsts, acc) -> function
          | Occur dst -> (dst :: dsts, acc)
          | Scope ([], elems) -> loop dsts acc elems
          | Scope (srcs, elems) ->
              let childs, acc = loop [] acc elems in
              ( dsts,
                List.fold_left (fun acc src -> (src, childs) :: acc) acc srcs ))
        (dsts, acc) elems
    in
    match loop [] [] !t with
    | [], acc -> acc
    | dsts, acc -> (Src.Everything, dsts) :: acc
end

let traverse_cmt cmt =
  let traverse = Traverse.create () in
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
          | Texp_ident (_, lid, vd) ->
              Traverse.add traverse
                (Dst.Value { uid = vd.val_uid; lid = lid_string lid })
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
    }
  in
  iter_on_annots iter cmt.cmt_annots;
  Traverse.to_deps traverse

let pp ppf t =
  List.iter
    (fun (src, dsts) ->
      Format.fprintf ppf "%a: %a@\n" Src.pp src (pp_list Dst.pp) dsts)
    t
