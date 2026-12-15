module Mstr = Map.Make (String)

(** Contains nothing, it's just a proof that [init] was called. *)
type t = Init

type lib_deps = (string * string list) list

let preds = []
let local_lib = "_build/install/default/lib"

let ocamlpath_with_local_lib ocamlpath =
  if Sys.file_exists local_lib then (
    Printf.eprintf
      "Using local libraries in %s. Update with 'dune build @install'.\n"
      local_lib;
    Some
      (match ocamlpath with Some p -> p ^ ":" ^ local_lib | None -> local_lib))
  else ocamlpath

(** Like [Findlib.package_deep_ancestors] but return a map containing
    dependencies between each packages. *)
let rec _ancestor_map acc pkgs =
  List.fold_left
    (fun acc pkg ->
      if Mstr.mem pkg acc then acc
      else
        match Findlib.package_ancestors preds pkg with
        | exception Fl_package_base.No_such_package _ ->
            Printf.eprintf "Error: Package %S not found\n" pkg;
            acc
        | ancestors -> _ancestor_map (Mstr.add pkg ancestors acc) ancestors)
    acc pkgs

let ancestor_map Init ~pkgs = Mstr.to_list (_ancestor_map Mstr.empty pkgs)
let package_directory Init ~pkg = Findlib.package_directory pkg

let package_archive Init ~pkg =
  match Findlib.package_property [ "byte" ] pkg "archive" with
  | exception Not_found -> None
  | archive when Filename.check_suffix archive ".cma" ->
      Some (Findlib.resolve_path ~base:(Findlib.package_directory pkg) archive)
  | _ -> None

let stdlib_path Init = Findlib.ocaml_stdlib ()

let init () =
  let env_ocamlpath = ocamlpath_with_local_lib (Sys.getenv_opt "OCAMLPATH") in
  Findlib.init ?env_ocamlpath ();
  Init
