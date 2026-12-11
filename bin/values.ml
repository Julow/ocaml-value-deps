open Lib

let traverse_package cmt_cache ~lib =
  match Cmt_cache.library_cmts cmt_cache ~lib with
  | [] -> Printf.eprintf "Warning: No .cmt files for package %S\n" lib
  | cmts ->
      List.iter
        (fun cmt ->
          Format.printf "%a@\n" Value_deps.pp (Value_deps.traverse_cmt cmt))
        cmts

let main pkgs =
  let libdeps = Library_deps.init () in
  let libs = Library_deps.ancestor_map libdeps ~pkgs in
  let cmt_cache = Cmt_cache.create libdeps ~libs in
  List.iter (fun (lib, _deps) -> traverse_package cmt_cache ~lib) libs
