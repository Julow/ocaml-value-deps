let _fpf = Format.fprintf

let pp_loc ppf loc =
  let p = loc.Location.loc_start in
  _fpf ppf "%s:%d" p.Lexing.pos_fname p.pos_lnum

let pp_string_loc ppf lid = _fpf ppf "%S %a" lid.Location.txt pp_loc lid.loc

let pp_list pp_a ppf l =
  let pp_sep ppf () = _fpf ppf " " in
  Format.pp_print_list ~pp_sep pp_a ppf l

module Src = struct
  type t = Everything | Value of Shape.Uid.t * string Location.loc

  let compare = Stdlib.compare

  let pp ppf = function
    | Everything -> _fpf ppf "(everything)"
    | Value (uid, nl) ->
        _fpf ppf "%a (%s %a)" Shape.Uid.print uid nl.txt pp_loc nl.loc
end

module Dst = struct
  type t =
    | Value of { uid : Shape.Uid.t; lid : string Location.loc }
    | Module of { path : Path.t; lid : string Location.loc }

  let pp ppf = function
    | Value { uid; _ } -> Shape.Uid.print ppf uid
    | Module { path; _ } -> _fpf ppf "%s" (Path.name path)

  let units_of_path p =
    List.filter_map
      (fun ident ->
        if Ident.persistent ident then Some (Ident.name ident) else None)
      (Path.heads p)
end

type approx = No_cma | No_cmt | Cmt_failed of string
[@@deriving show { with_path = false }]

module SM = Map.Make (String)
module VM = Shape.Uid.Map

let _pp_sm pp_v ppf m =
  _fpf ppf "@[<v 0>";
  SM.iter (fun k v -> _fpf ppf "@[<hv 2>%s:@ %a@]@," k pp_v v) m;
  _fpf ppf "@]"

type value = {
  loc : string Location.loc; [@printer pp_string_loc]
  val_deps : Dst.t list;
}
[@@deriving show { with_path = false }]

type cu = {
  cu_deps : string list;
  values : value VM.t; [@polyprinter VM.print]
  cu_val_deps : Dst.t list;
  approx : approx option;
}
[@@deriving show { with_path = false }]

type lib = {
  lib_deps : string list;
  units : cu SM.t; [@polyprinter _pp_sm]
  approx : approx option;
}
[@@deriving show { with_path = false }]

type t = (lib SM.t[@polyprinter _pp_sm]) [@@deriving show]
