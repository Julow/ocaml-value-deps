open Deps

let archive_of_package libdeps ~pkg =
  match Library_deps.package_archive libdeps ~pkg with
  | None ->
      Printf.eprintf "Warning: No .cma file for package %S\n%!" pkg;
      None
  | Some fname -> Some (Cma_deps.read ~fname)

(** Take definition to declaration dependencies into account. *)
let add_declarations ~is_value cmt values =
  let is_of_unit = function
    | Shape.Uid.Item { comp_unit; _ } ->
        String.equal comp_unit cmt.Cmt_format.cmt_modname
    | _ -> false
  in
  let add_dep ~decl ~loc ~uid values =
    let dep = Dst.Value { uid; lid = loc } in
    VM.update decl
      (function
        | Some decl -> Some { decl with val_deps = dep :: decl.val_deps }
        | None -> Some { loc; val_deps = [ dep ] })
      values
  in
  List.fold_left
    (fun values (_, uid, decl) ->
      if is_of_unit decl then
        match VM.find_opt uid values with
        | Some { loc; _ } -> add_dep ~decl ~loc ~uid values
        (* Included from an other unit. *)
        | None when (not (is_of_unit uid)) && is_value uid ->
            add_dep ~decl ~loc:(Location.mknoloc "") ~uid values
        (* Not a value. *)
        | None -> values
      else values)
    values cmt.Cmt_format.cmt_declaration_dependencies

(** @raise Failure *)
let analyze_cmt ~is_value cmt =
  let values, cu_deps =
    List.fold_left
      (fun (values, cu_deps) (src, val_deps) ->
        match src with
        | Src.Everything -> (values, val_deps @ cu_deps)
        | Value (uid, loc) -> (VM.add uid { loc; val_deps } values, cu_deps))
      (VM.empty, [])
      (Value_deps.traverse_cmt cmt)
  in
  (add_declarations ~is_value cmt values, cu_deps)

let analyze_units ~is_value pkg_cmts units =
  List.fold_left
    (fun units (name, cu_deps) ->
      let (values, cu_val_deps), approx =
        let empty = (VM.empty, []) in
        match SM.find_opt name pkg_cmts with
        | Some cmt -> (
            try (analyze_cmt ~is_value cmt, None)
            with Failure msg -> (empty, Some (Cmt_failed msg)))
        | None ->
            Printf.eprintf "Warning: No cmt for module %s\n%!" name;
            (empty, Some No_cmt)
      in
      SM.add name { cu_deps; values; cu_val_deps; approx } units)
    SM.empty units

let analyze_stdlib ~is_value libdeps cmt_cache acc =
  let stdlib_path = Library_deps.stdlib_path libdeps in
  let units =
    let units = Cma_deps.read ~fname:(stdlib_path ^ "/stdlib.cma") in
    let pkg_cmts = Cmt_cache.cmts_by_unit cmt_cache ~lib:"stdlib" in
    analyze_units ~is_value pkg_cmts units
  in
  SM.add "stdlib" { lib_deps = []; units; approx = None } acc

let analyze_libraries libdeps cmt_cache ~libs =
  let is_value = Cmt_cache.is_value cmt_cache in
  List.fold_left
    (fun libs (name, lib_deps) ->
      let units, approx =
        match archive_of_package libdeps ~pkg:name with
        | Some cma_deps ->
            let pkg_cmts = Cmt_cache.cmts_by_unit cmt_cache ~lib:name in
            (analyze_units ~is_value pkg_cmts cma_deps, None)
        | None -> (SM.empty, Some No_cma)
      in
      SM.add name { lib_deps; units; approx } libs)
    (analyze_stdlib ~is_value libdeps cmt_cache SM.empty)
    libs
