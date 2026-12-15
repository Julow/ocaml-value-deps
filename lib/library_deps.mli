(** Use findlib to compute dependencies between OCaml libraries. *)

type t
type lib_deps = (string * string list) list

val init : unit -> t
(** Must be called before any other function in this module. *)

val ancestor_map : t -> pkgs:string list -> lib_deps
(** Return the specified pkgs and all the transitive dependencies, with the
    direct dependency of each. *)

val package_directory : t -> pkg:string -> string
(** Absolute path. *)

val package_archive : t -> pkg:string -> string option
(** Absolute path of the [.cma] file of a package. *)

val stdlib_path : t -> string
(** Path to the stdlib modules. *)
