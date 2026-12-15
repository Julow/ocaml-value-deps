(** Extract the list of modules in a [.cma] file and their dependencies. *)

type t = (string * string list) list

val read : fname:string -> t
(** @raise Failure If the [.cma] couldn't be read. *)

val pp : Format.formatter -> t -> unit
