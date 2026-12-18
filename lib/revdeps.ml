open Deps

let _fpf = Format.fprintf

module P = struct
  type ('a, 'b) or_all = All of 'a | Part of 'a * 'b [@@deriving ord]
  type lib = string [@@deriving ord]
  type cu = string [@@deriving ord]
  type value = Shape.Uid.t [@@deriving ord]
  type t = (lib, (cu, value) or_all) or_all [@@deriving ord]

  let parent = function
    | All _ -> None
    | Part (lib, All _) -> Some (All lib)
    | Part (lib, Part (cu, _)) -> Some (Part (lib, All cu))

  let pp_p pp_a pp_b ppf = function
    | All a -> _fpf ppf "%a.*" pp_a a
    | Part (a, b) -> _fpf ppf "%a.%a" pp_a a pp_b b

  let pp =
    let str = Format.pp_print_string in
    pp_p str (pp_p str Shape.Uid.print)
end

open P
module PM = Map.Make (P)
module PS = Set.Make (P)

module Env = struct
  type t = { p_of_uid : P.t VM.t; p_of_unit : P.t SM.t }

  let empty = { p_of_uid = VM.empty; p_of_unit = SM.empty }
  let find_uid env uid = VM.find_opt uid env.p_of_uid
  let find_unit env unit = SM.find_opt unit env.p_of_unit

  let of_values ~lib ~unit values acc =
    VM.fold
      (fun uid _ acc -> VM.add uid (Part (lib, Part (unit, uid))) acc)
      values acc

  let of_units ~lib dunits acc =
    let p_of_unit =
      SM.fold
        (fun unit _ acc -> SM.add unit (Part (lib, All unit)) acc)
        dunits acc.p_of_unit
    and p_of_uid =
      SM.fold
        (fun unit dunit acc -> of_values ~lib ~unit dunit.values acc)
        dunits acc.p_of_uid
    in
    { p_of_unit; p_of_uid }

  let of_libs dlibs =
    SM.fold (fun lib dlib acc -> of_units ~lib dlib.units acc) dlibs empty
end

type t = { env : Env.t; revdeps : PS.t PM.t }

let is_stdlib = function
  | All "stdlib" | Part ("stdlib", _) -> true
  | _ -> false

let pp ppf t =
  _fpf ppf "@[<v>";
  PM.iter
    (fun a b ->
      (* Don't print stdlib dependencies to reduce test output. *)
      if not (is_stdlib a) then
        _fpf ppf "@[<hov 2>%a ->@ %a@]@," P.pp a (pp_list P.pp) (PS.elements b))
    t.revdeps;
  _fpf ppf "@]"

let add_dep p' p acc =
  PM.update p'
    (function None -> Some (PS.singleton p) | Some ps -> Some (PS.add p ps))
    acc

let add_unit_dep env unit p acc =
  match Env.find_unit env unit with
  | Some p' -> add_dep p' p acc
  | None ->
      Format.eprintf "Warning: %a depends on unknown module %S\n" P.pp p unit;
      acc

let add_uid_dep env uid p acc =
  match Env.find_uid env uid with
  | Some p' -> add_dep p' p acc
  | None ->
      Format.eprintf "Warning: %a depends on unknown value %a\n" P.pp p
        Shape.Uid.print uid;
      acc

let add_dst env p acc = function
  | Dst.Value { uid; _ } -> add_uid_dep env uid p acc
  | Module { path; _ } ->
      List.fold_left
        (fun acc unit -> add_unit_dep env unit p acc)
        acc (Dst.units_of_path path)

let of_value env ~lib ~unit uid dvalue acc =
  let p = Part (lib, Part (unit, uid)) in
  List.fold_left (add_dst env p) acc dvalue.val_deps

let of_values env ~lib ~unit dvalues acc =
  VM.fold (of_value env ~lib ~unit) dvalues acc

let of_unit env ~lib unit (dunit : Deps.cu) acc =
  let p = Part (lib, All unit) in
  let acc =
    match dunit.approx with
    | Some _ ->
        List.fold_left
          (fun acc cu_dep -> add_unit_dep env cu_dep p acc)
          acc dunit.cu_deps
    | None -> acc
  in
  let acc = List.fold_left (add_dst env p) acc dunit.cu_val_deps in
  of_values env ~lib ~unit dunit.values acc

let of_units env ~lib dunits acc = SM.fold (of_unit env ~lib) dunits acc

let of_lib env lib dlib acc =
  let acc =
    match dlib.approx with
    | Some _ ->
        let p = All lib in
        List.fold_left
          (fun acc lib_dep -> add_dep (All lib_dep) p acc)
          acc dlib.lib_deps
    | None -> acc
  in
  of_units env ~lib dlib.units acc

let of_libs env dlibs acc = SM.fold (of_lib env) dlibs acc

let of_deps dlibs =
  let env = Env.of_libs dlibs in
  { env; revdeps = of_libs env dlibs PM.empty }

let p_of_uid t uid = Env.find_uid t.env uid

(** Everything that transitively depends on [q]. *)
let lookup t q =
  (* Add revdeps of [q] and its parents to the queue. *)
  let rec push_deps queue p =
    let queue =
      match PM.find_opt p t.revdeps with
      | Some deps -> PS.union deps queue
      | None -> queue
    in
    match parent p with Some p -> push_deps queue p | None -> queue
  in
  let rec loop acc queue =
    match PS.choose_opt queue with
    | None -> acc
    | Some p ->
        let queue = PS.remove p queue in
        if PS.mem p acc then loop acc queue
        else loop (PS.add p acc) (push_deps queue p)
  in
  loop PS.empty (push_deps PS.empty q)

let subgraph t dlibs ps =
  (* Values grouped by unit. Empty list means dependency on all values. *)
  let unit_values =
    PS.fold
      (fun p acc ->
        match p with
        | Part (_, All unit) ->
            if SM.mem unit acc then acc else SM.add unit [] acc
        | Part (_, Part (unit, uid)) -> SM.add_to_list unit uid acc
        | All _ -> acc)
      ps SM.empty
  in
  (* Units grouped by library. *)
  let libs =
    let libs =
      PS.fold
        (fun p acc -> match p with All lib -> SM.add lib [] acc | _ -> acc)
        ps SM.empty
    in
    SM.fold
      (fun unit uids acc ->
        match Env.find_unit t.env unit with
        | Some (Part (lib, _)) -> SM.add_to_list lib (unit, uids) acc
        | _ -> acc)
      unit_values libs
  in
  (* Whether a path or a unit is in [ps]. *)
  let rec covered_path p =
    PS.mem p ps
    || match parent p with Some p -> covered_path p | None -> false
  in
  let covered_path_opt = function Some p -> covered_path p | None -> false in
  let covered_unit unit =
    SM.mem unit unit_values || covered_path_opt (Env.find_unit t.env unit)
  in
  let filter_dsts =
    List.filter (function
      | Dst.Value { uid; _ } -> covered_path_opt (Env.find_uid t.env uid)
      | Dst.Module { path; _ } ->
          List.exists covered_unit (Dst.units_of_path path))
  in
  (* Construct a graph with only the edges in [ps]. *)
  let value dunit acc uid =
    match VM.find_opt uid dunit.values with
    | Some dvalue ->
        VM.add uid { dvalue with val_deps = filter_dsts dvalue.val_deps } acc
    | None -> acc
  in
  let unit dlib acc (name, uids) =
    match SM.find_opt name dlib.units with
    | Some dunit ->
        SM.add name
          {
            dunit with
            cu_deps = List.filter covered_unit dunit.cu_deps;
            values = List.fold_left (value dunit) VM.empty uids;
            cu_val_deps = filter_dsts dunit.cu_val_deps;
          }
          acc
    | None -> acc
  in
  SM.filter_map
    (fun lib units ->
      Option.map
        (fun dlib ->
          let lib_deps = List.filter (fun l -> SM.mem l libs) dlib.lib_deps in
          let units = List.fold_left (unit dlib) SM.empty units in
          { dlib with lib_deps; units })
        (SM.find_opt lib dlibs))
    libs
