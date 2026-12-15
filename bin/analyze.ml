open Lib

let main libs =
  let libdeps = Library_deps.init () in
  let libs = Library_deps.ancestor_map libdeps ~pkgs:libs in
  let cmt_cache = Cmt_cache.create libdeps ~libs in
  let deps = Combined.analyze_libraries libdeps cmt_cache ~libs in
  (* Don't print the stdlib because it's too big. *)
  Format.printf "%a@\n%!" Deps.pp (Deps.SM.remove "stdlib" deps)
