type t = {
  libs_tbl : (string, Cmt_format_540.cmt_infos list) Hashtbl.t;
  units_tbl : (string, Cmt_format_540.cmt_infos) Hashtbl.t;
}

let read_cmt path =
  match Cmt_format_540.read path with
  | Some _, None | None, None ->
      Printf.eprintf "Warning: Couldn't read cmt at %S\n%!" path;
      None
  | _, (Some _ as cmt) -> cmt

let read_cmts_of_lib libdeps lib =
  let dir = Library_deps.package_directory libdeps ~pkg:lib in
  Fs_utils.scan_dir
    (fun acc path ->
      if String.ends_with ~suffix:".cmt" path then
        match read_cmt path with Some cmt -> cmt :: acc | None -> acc
      else acc)
    [] dir

let create libdeps ~libs =
  let libs_tbl = Hashtbl.create (List.length libs) in
  let units_tbl = Hashtbl.create 256 in
  List.iter
    (fun (lib, _) ->
      let cmts = read_cmts_of_lib libdeps lib in
      Hashtbl.replace libs_tbl lib cmts;
      List.iter
        (fun cmt ->
          Hashtbl.replace units_tbl cmt.Cmt_format_540.cmt_modname cmt)
        cmts)
    libs;
  { libs_tbl; units_tbl }

let library_cmts t ~lib =
  match Hashtbl.find_opt t.libs_tbl lib with Some cmts -> cmts | None -> []

let cmts_by_unit t ~lib =
  List.fold_left
    (fun acc cmt -> Deps.SM.add cmt.Cmt_format_540.cmt_modname cmt acc)
    Deps.SM.empty (library_cmts t ~lib)

let read_unit_shape t ~unit_name =
  match Hashtbl.find_opt t.units_tbl unit_name with
  | Some cmt -> cmt.Cmt_format_540.cmt_impl_shape
  | None -> None
