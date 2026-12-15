open Lib

let traverse_package libdeps ~pkg =
  match Library_deps.package_archive libdeps ~pkg with
  | None -> Printf.eprintf "Warning: No .cma file for package %S\n" pkg
  | Some fname ->
      let deps = Cma_deps.read ~fname in
      Format.printf "Traversing %s@\n%a@\n" fname Cma_deps.pp deps

let main pkgs =
  let libdeps = Library_deps.init () in
  let pkgs_deps = Library_deps.ancestor_map libdeps ~pkgs in
  List.iter (fun (pkg, _deps) -> traverse_package libdeps ~pkg) pkgs_deps
