open Lib
module PS = Revdeps.PS

let failwith fmt = Format.kasprintf failwith fmt

let p_of_uid revdeps uid query =
  match (Revdeps.p_of_uid revdeps uid, uid) with
  | Some p, _ -> p
  | None, Shape.Uid.Item _ -> failwith "Not in the analyzed libraries: %S" query
  | None, _ -> failwith "Not a value: %S" query

let resolve_query cmt_cache revdeps query =
  match Shape_resolve.resolve_path cmt_cache query with
  | Some uid -> p_of_uid revdeps uid query
  | None -> failwith "Couldn't resolve %S" query

let main query libs =
  let libdeps = Library_deps.init () in
  let libs = Library_deps.ancestor_map libdeps ~pkgs:libs in
  let cmt_cache = Cmt_cache.create libdeps ~libs in
  let deps = Combined.analyze_libraries libdeps cmt_cache ~libs in
  let revdeps = Revdeps.of_deps deps in
  let p = resolve_query cmt_cache revdeps query in
  let ps = PS.add p (Revdeps.lookup revdeps p) in
  Format.printf "@[<v>Resolving %a@,%a@]@." Revdeps.P.pp p
    (Format.pp_print_list Revdeps.P.pp)
    (PS.elements ps)
