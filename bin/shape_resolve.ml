open Lib

let shape_of_path unit components =
  let open Shape in
  let proj kind shape name = proj shape (Item.make name kind) in
  let rec loop shape = function
    | [] -> shape
    | [ name ] -> proj Sig_component_kind.Value shape name
    | name :: rest -> loop (proj Sig_component_kind.Module shape name) rest
  in
  loop (for_persistent_unit unit) components

let rec uid_of_result =
  let open Shape_reduce in
  function
  | Resolved uid -> Some uid
  | Resolved_alias (_, result) -> uid_of_result result
  | Unresolved _ | Approximated _ | Internal_error_missing_uid -> None

(** Resolve an OCaml path to a [Lookup.P.t]. *)
let resolve_path cmt_cache path =
  let module R = Shape_reduce.Make (struct
    let fuel = 10
    let read_unit_shape = Cmt_cache.read_unit_shape cmt_cache
  end) in
  match String.split_on_char '.' path with
  | [] | [ _ ] -> None
  | unit :: components -> (
      let result = R.reduce_for_uid Env.empty (shape_of_path unit components) in
      match uid_of_result result with Some _ as uid -> uid | None -> None)
