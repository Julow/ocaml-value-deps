open Cmt_format

type t = {
  libs_tbl : (string, cmt_infos list) Hashtbl.t;
  units_tbl : (string, cmt_infos) Hashtbl.t;
}

let read_cmt path =
  match read path with
  | Some _, None | None, None ->
      Printf.eprintf "Warning: Couldn't read cmt at %S\n%!" path;
      None
  | _, (Some _ as cmt) -> cmt

let cmts_of_dir dir =
  Fs_utils.scan_dir
    (fun acc path ->
      if String.ends_with ~suffix:".cmt" path then
        match read_cmt path with Some cmt -> cmt :: acc | None -> acc
      else acc)
    [] dir

let add_lib t name cmts =
  Hashtbl.replace t.libs_tbl name cmts;
  List.iter (fun cmt -> Hashtbl.replace t.units_tbl cmt.cmt_modname cmt) cmts

(** Add the stdlib to the cache with name "stdlib". *)
let add_stdlib t libdeps =
  let stdlib_path = Library_deps.stdlib_path libdeps in
  let cmts = cmts_of_dir stdlib_path in
  add_lib t "stdlib" cmts

let create libdeps ~libs =
  let libs_tbl = Hashtbl.create (List.length libs) in
  let units_tbl = Hashtbl.create 256 in
  let t = { libs_tbl; units_tbl } in
  List.iter
    (fun (lib, _) ->
      let dir = Library_deps.package_directory libdeps ~pkg:lib in
      let cmts = cmts_of_dir dir in
      add_lib t lib cmts)
    libs;
  add_stdlib t libdeps;
  t

let library_cmts t ~lib =
  match Hashtbl.find_opt t.libs_tbl lib with Some cmts -> cmts | None -> []

let cmts_by_unit t ~lib =
  List.fold_left
    (fun acc cmt -> Deps.SM.add cmt.cmt_modname cmt acc)
    Deps.SM.empty (library_cmts t ~lib)

let read_unit_shape t ~unit_name =
  match Hashtbl.find_opt t.units_tbl unit_name with
  | Some cmt -> cmt.cmt_impl_shape
  | None -> None

let cmt_of_uid t uid =
  match uid with
  | Shape.Uid.Item { comp_unit; _ } -> Hashtbl.find_opt t.units_tbl comp_unit
  | _ -> None

let find_definitions_of_uid t uid =
  match cmt_of_uid t uid with
  | Some cmt ->
      List.filter_map
        (fun (_, def, decl) ->
          if Shape.Uid.equal decl uid then Some def else None)
        cmt.cmt_declaration_dependencies
  | None -> []

let is_value t uid =
  let uid_to_decl t uid =
    match cmt_of_uid t uid with
    | Some cmt -> Shape.Uid.Tbl.find_opt cmt.cmt_uid_to_decl uid
    | None -> None
  in
  let rec loop uid =
    match uid_to_decl t uid with
    | Some (Typedtree.Value _ | Value_binding _) -> true
    | Some _ -> false
    | None -> List.exists loop (find_definitions_of_uid t uid)
  in
  loop uid
