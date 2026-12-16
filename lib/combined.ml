open Deps

let archive_of_package libdeps ~pkg =
  match Library_deps.package_archive libdeps ~pkg with
  | None ->
      Printf.eprintf "Warning: No .cma file for package %S\n%!" pkg;
      None
  | Some fname -> Some (Cma_deps.read ~fname)

(** Take definition to declaration dependencies into account. *)
let add_declarations cmt values =
  let is_of_unit = function
    | Shape.Uid.Item { comp_unit; _ } ->
        String.equal comp_unit cmt.Cmt_format.cmt_modname
    | _ -> false
  in
  let add_dep loc dep = function
    | Some decl -> Some { decl with val_deps = dep :: decl.val_deps }
    | None -> Some { loc; val_deps = [ dep ] }
  in
  List.fold_left
    (fun values (_, uid, decl) ->
      if is_of_unit decl then
        match VM.find_opt uid values with
        | Some value ->
            let dep = Dst.Value { uid; lid = value.loc } in
            VM.update decl (add_dep value.loc dep) values
        | None -> (* Not a value *) values
      else values)
    values cmt.Cmt_format.cmt_declaration_dependencies

(** @raise Failure *)
let analyze_cmt cmt =
  let values, cu_deps =
    List.fold_left
      (fun (values, cu_deps) (src, val_deps) ->
        match src with
        | Src.Everything -> (values, val_deps @ cu_deps)
        | Value (uid, loc) -> (VM.add uid { loc; val_deps } values, cu_deps))
      (VM.empty, [])
      (Value_deps.traverse_cmt cmt)
  in
  (add_declarations cmt values, cu_deps)

let analyze_units pkg_cmts units =
  List.fold_left
    (fun units (name, cu_deps) ->
      let (values, cu_val_deps), approx =
        let empty = (VM.empty, []) in
        match SM.find_opt name pkg_cmts with
        | Some cmt -> (
            try (analyze_cmt cmt, None)
            with Failure msg -> (empty, Some (Cmt_failed msg)))
        | None ->
            Printf.eprintf "Warning: No cmt for module %s\n%!" name;
            (empty, Some No_cmt)
      in
      SM.add name { cu_deps; values; cu_val_deps; approx } units)
    SM.empty units

let analyze_stdlib libdeps acc =
  let stdlib_path = Library_deps.stdlib_path libdeps in
  let units = Cma_deps.read ~fname:(stdlib_path ^ "/stdlib.cma") in
  let units =
    (* Don't read the stdlib's cmts before they are huge and contain a lot of
       uids that don't resolve. *)
    List.fold_left
      (fun units (name, cu_deps) ->
        SM.add name
          { cu_deps; values = VM.empty; cu_val_deps = []; approx = Some No_cmt }
          units)
      SM.empty units
  in
  SM.add "stdlib" { lib_deps = []; units; approx = None } acc

let analyze_libraries libdeps cmt_cache ~libs =
  List.fold_left
    (fun libs (name, lib_deps) ->
      let units, approx =
        match archive_of_package libdeps ~pkg:name with
        | Some cma_deps ->
            let pkg_cmts = Cmt_cache.cmts_by_unit cmt_cache ~lib:name in
            (analyze_units pkg_cmts cma_deps, None)
        | None -> (SM.empty, Some No_cma)
      in
      SM.add name { lib_deps; units; approx } libs)
    (analyze_stdlib libdeps SM.empty)
    libs
