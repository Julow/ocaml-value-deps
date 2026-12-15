open Cmo_format
open Deps

type t = (string * string list) list

(** Consumes the magic. *)
let check_magic ic =
  let magic = Config.cma_magic_number in
  match In_channel.really_input_string ic (String.length magic) with
  | Some s when String.equal s magic -> ()
  | Some _ | None -> failwith "Bad OCaml version"

(** See [scan_file] in [bytecomp/bytelink.ml]. *)
let read_library fname =
  let read ic =
    check_magic ic;
    try
      let toc_pos = input_binary_int ic in
      In_channel.seek ic (Int64.of_int toc_pos);
      (Marshal.from_channel ic : library)
    with _ -> failwith (Printf.sprintf "%s: Corrupted .cma file" fname)
  in
  try In_channel.with_open_bin fname read with Sys_error msg -> failwith msg

let of_library lib =
  List.map
    (fun cu ->
      let (Compunit name) = cu.cu_name in
      let imports = List.map fst cu.cu_imports in
      (name, imports))
    lib.lib_units

let read ~fname = of_library (read_library fname)

let pp ppf t =
  List.iter
    (fun (unit, imports) ->
      Format.fprintf ppf "%s: %a@\n" unit
        (pp_list Format.pp_print_string)
        imports)
    t
