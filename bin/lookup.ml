open Lib
module P = Revdeps.P
module PS = Revdeps.PS
module SM = Deps.SM

let failwith fmt = Format.kasprintf failwith fmt

let lib_of_unit deps unit_name =
  let r = ref None in
  let _ =
    SM.exists
      (fun lib_name dlib ->
        if SM.mem unit_name dlib.Deps.units then (
          r := Some lib_name;
          true)
        else false)
      deps
  in
  !r

let p_of_uid deps uid query =
  match uid with
  | Shape.Uid.Item { comp_unit; _ } -> (
      match lib_of_unit deps comp_unit with
      | Some lib -> P.Part (lib, P.Part (comp_unit, uid))
      | None -> failwith "Not in the analyzed libraries: %S" query)
  | _ -> failwith "Not a value: %S" query

let resolve_query cmt_cache deps query =
  match Shape_resolve.resolve_path cmt_cache query with
  | Some uid -> p_of_uid deps uid query
  | None -> failwith "Couldn't resolve %S" query

let main query libs =
  let libdeps = Library_deps.init () in
  let libs = Library_deps.ancestor_map libdeps ~pkgs:libs in
  let cmt_cache = Cmt_cache.create libdeps ~libs in
  let deps = Combined.analyze_libraries libdeps cmt_cache ~libs in
  let revdeps = Revdeps.of_deps deps in
  let p = resolve_query cmt_cache deps query in
  Format.printf "@[<v>Resolving %a@," Revdeps.P.pp p;
  PS.iter
    (fun p -> Format.printf "%a@," Revdeps.P.pp p)
    (Revdeps.lookup revdeps p);
  Format.printf "@]@."
