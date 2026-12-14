module P : sig
  type ('a, 'b) or_all = All of 'a | Part of 'a * 'b
  type lib = string
  type cu = string
  type value = Shape.Uid.t
  type t = (lib, (cu, value) or_all) or_all

  val parent : t -> t option
  val compare : t -> t -> int
  val pp : Format.formatter -> t -> unit
end

module PM : module type of Map.Make (P)
module PS : module type of Set.Make (P)

type t = PS.t PM.t

val of_deps : Deps.t -> t

val lookup : t -> P.t -> PS.t
(** Everything that transitively depends on the given path. *)

val pp : Format.formatter -> t -> unit
