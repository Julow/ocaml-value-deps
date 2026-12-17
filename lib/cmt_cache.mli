(** Reads the [.cmt] files of a library, at most once per library. The standard
    library is cached with name "stdlib". *)

type t

val create : Library_deps.t -> libs:Library_deps.lib_deps -> t
val library_cmts : t -> lib:string -> Cmt_format.cmt_infos list
val cmts_by_unit : t -> lib:string -> Cmt_format.cmt_infos Deps.SM.t

val read_unit_shape : t -> unit_name:string -> Shape.t option
(** Shape loading function for [Shape_reduce.Make]. *)

val is_value : t -> Shape.Uid.t -> bool
(** Whether the given uid points to a value. *)
