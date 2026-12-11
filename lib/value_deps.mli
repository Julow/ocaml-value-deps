(** Value bindings in a module and their dependencies. *)

type t = (Deps.Src.t * Deps.Dst.t list) list

val traverse_cmt : Cmt_format_540.cmt_infos -> t
val pp : Format.formatter -> t -> unit
