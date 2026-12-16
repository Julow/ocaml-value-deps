  $ dune build @install

  $ ocaml-value-deps analyze test.b
  test.a:
    { lib_deps = [];
      units =
      A:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "A"];
          values =
          { (A.0 { loc = "a" a/a.ml:1; val_deps = [] })
           (A.1 { loc = "b" a/a.ml:2; val_deps = [A.0; [intf]Stdlib.46] })
           (A.2 { loc = "c" a/a.ml:6; val_deps = [] })
           (A.4 { loc = "d" a/a.ml:9; val_deps = [A.2; A.0; [intf]Stdlib.46] })
           (A.6 { loc = "e" a/a.ml:12; val_deps = [A.4] })
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [] })
           (A.11 { loc = "r" a/a.ml:18; val_deps = [A.9] })
           (A.12 { loc = "f" a/a.ml:20; val_deps = [A.9] })
           (A.13 { loc = "g" a/a.ml:22; val_deps = [A.12] })
           (A.14 { loc = "h" a/a.ml:22; val_deps = [A.12] }) };
          cu_val_deps = [A.9; M; Stdlib.Map.Make; Stdlib.String]; approx = None
          }
      ; approx = None }
  test.b:
    { lib_deps = ["test.a"; "test.c"];
      units =
      B:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "C"; "B";
            "A"];
          values =
          { (B.0 { loc = "a" b/b.ml:1; val_deps = [A.0] })
           (B.1 { loc = "d" b/b.ml:2; val_deps = [A.4] })
           (B.3 { loc = "g" b/b.ml:8; val_deps = [A.1] })
           (B.4 { loc = "e" b/b.ml:10; val_deps = [A.4; A.M] })
           (B.5 { loc = "x" b/b.ml:12; val_deps = [[intf]C.0] }) };
          cu_val_deps = [A.M; A]; approx = None }
      ; approx = None }
  test.c:
    { lib_deps = [];
      units =
      C:
        { cu_deps = ["Stdlib"; "CamlinternalFormatBasics"; "C"];
          values =
          { ([intf]C.0 { loc = "x" c/c.ml:1; val_deps = [C.0] })
           (C.0 { loc = "x" c/c.ml:1; val_deps = [] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ ocaml-value-deps analyze test.a
  test.a:
    { lib_deps = [];
      units =
      A:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "A"];
          values =
          { (A.0 { loc = "a" a/a.ml:1; val_deps = [] })
           (A.1 { loc = "b" a/a.ml:2; val_deps = [A.0; [intf]Stdlib.46] })
           (A.2 { loc = "c" a/a.ml:6; val_deps = [] })
           (A.4 { loc = "d" a/a.ml:9; val_deps = [A.2; A.0; [intf]Stdlib.46] })
           (A.6 { loc = "e" a/a.ml:12; val_deps = [A.4] })
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [] })
           (A.11 { loc = "r" a/a.ml:18; val_deps = [A.9] })
           (A.12 { loc = "f" a/a.ml:20; val_deps = [A.9] })
           (A.13 { loc = "g" a/a.ml:22; val_deps = [A.12] })
           (A.14 { loc = "h" a/a.ml:22; val_deps = [A.12] }) };
          cu_val_deps = [A.9; M; Stdlib.Map.Make; Stdlib.String]; approx = None
          }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ ocaml-value-deps lookup C.x test.b
  Resolving test.c.C.C.0
  test.b.B.B.5
  test.c.C.[intf]C.0
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.10 depends on unknown value CamlinternalFormat.13
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.10 depends on unknown value CamlinternalFormat.13
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.315 depends on unknown value CamlinternalFormat.318
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.4405 depends on unknown value CamlinternalFormat.4416
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.4405 depends on unknown value CamlinternalFormat.4410
  Warning: stdlib.CamlinternalFormat.CamlinternalFormat.5905 depends on unknown value CamlinternalFormat.6460
  Warning: stdlib.CamlinternalMod.CamlinternalMod.7 depends on unknown value CamlinternalMod.24
  Warning: stdlib.CamlinternalMod.CamlinternalMod.7 depends on unknown value CamlinternalMod.24
  Warning: stdlib.CamlinternalMod.CamlinternalMod.29 depends on unknown value CamlinternalMod.37
  Warning: stdlib.CamlinternalMod.CamlinternalMod.29 depends on unknown value CamlinternalMod.37
  Warning: stdlib.CamlinternalMod.CamlinternalMod.30 depends on unknown value CamlinternalMod.41
  Warning: stdlib.CamlinternalMod.CamlinternalMod.30 depends on unknown value CamlinternalMod.41
  Warning: stdlib.CamlinternalMod.CamlinternalMod.30 depends on unknown value CamlinternalMod.41
  Warning: stdlib.CamlinternalOO.CamlinternalOO.26 depends on unknown value CamlinternalOO.29
  Warning: stdlib.CamlinternalOO.CamlinternalOO.63 depends on unknown value CamlinternalOO.67
  Warning: stdlib.CamlinternalOO.CamlinternalOO.63 depends on unknown value CamlinternalOO.67
  Warning: stdlib.CamlinternalOO.CamlinternalOO.143 depends on unknown value CamlinternalOO.152
  Warning: stdlib.CamlinternalOO.CamlinternalOO.143 depends on unknown value CamlinternalOO.152
  Warning: stdlib.CamlinternalOO.CamlinternalOO.143 depends on unknown value CamlinternalOO.151
  Warning: stdlib.CamlinternalOO.CamlinternalOO.143 depends on unknown value CamlinternalOO.151
  Warning: stdlib.CamlinternalOO.CamlinternalOO.251 depends on unknown value CamlinternalOO.257
  Warning: stdlib.Stdlib__Array.Stdlib__Array.21 depends on unknown value Stdlib__Array.25
  Warning: stdlib.Stdlib__Array.Stdlib__Array.21 depends on unknown value Stdlib__Array.25
  Warning: stdlib.Stdlib__Array.Stdlib__Array.26 depends on unknown value Stdlib__Array.31
  Warning: stdlib.Stdlib__Array.Stdlib__Array.32 depends on unknown value Stdlib__Array.37
  Warning: stdlib.Stdlib__Array.Stdlib__Array.32 depends on unknown value Stdlib__Array.39
  Warning: stdlib.Stdlib__Array.Stdlib__Array.32 depends on unknown value Stdlib__Array.37
  Warning: stdlib.Stdlib__Array.Stdlib__Array.32 depends on unknown value Stdlib__Array.39
  Warning: stdlib.Stdlib__Array.Stdlib__Array.32 depends on unknown value Stdlib__Array.37
  Warning: stdlib.Stdlib__Array.Stdlib__Array.62 depends on unknown value Stdlib__Array.65
  Warning: stdlib.Stdlib__Array.Stdlib__Array.66 depends on unknown value Stdlib__Array.70
  Warning: stdlib.Stdlib__Array.Stdlib__Array.66 depends on unknown value Stdlib__Array.70
  Warning: stdlib.Stdlib__Array.Stdlib__Array.71 depends on unknown value Stdlib__Array.76
  Warning: stdlib.Stdlib__Array.Stdlib__Array.71 depends on unknown value Stdlib__Array.76
  Warning: stdlib.Stdlib__Array.Stdlib__Array.77 depends on unknown value Stdlib__Array.80
  Warning: stdlib.Stdlib__Array.Stdlib__Array.77 depends on unknown value Stdlib__Array.80
  Warning: stdlib.Stdlib__Array.Stdlib__Array.81 depends on unknown value Stdlib__Array.84
  Warning: stdlib.Stdlib__Array.Stdlib__Array.81 depends on unknown value Stdlib__Array.84
  Warning: stdlib.Stdlib__Array.Stdlib__Array.81 depends on unknown value Stdlib__Array.84
  Warning: stdlib.Stdlib__Array.Stdlib__Array.85 depends on unknown value Stdlib__Array.92
  Warning: stdlib.Stdlib__Array.Stdlib__Array.85 depends on unknown value Stdlib__Array.92
  Warning: stdlib.Stdlib__Array.Stdlib__Array.85 depends on unknown value Stdlib__Array.92
  Warning: stdlib.Stdlib__Array.Stdlib__Array.93 depends on unknown value Stdlib__Array.96
  Warning: stdlib.Stdlib__Array.Stdlib__Array.93 depends on unknown value Stdlib__Array.96
  Warning: stdlib.Stdlib__Array.Stdlib__Array.97 depends on unknown value Stdlib__Array.102
  Warning: stdlib.Stdlib__Array.Stdlib__Array.97 depends on unknown value Stdlib__Array.102
  Warning: stdlib.Stdlib__Array.Stdlib__Array.97 depends on unknown value Stdlib__Array.102
  Warning: stdlib.Stdlib__Array.Stdlib__Array.136 depends on unknown value Stdlib__Array.141
  Warning: stdlib.Stdlib__Array.Stdlib__Array.142 depends on unknown value Stdlib__Array.151
  Warning: stdlib.Stdlib__Array.Stdlib__Array.142 depends on unknown value Stdlib__Array.151
  Warning: stdlib.Stdlib__Array.Stdlib__Array.154 depends on unknown value Stdlib__Array.159
  Warning: stdlib.Stdlib__Array.Stdlib__Array.227 depends on unknown value Stdlib__Array.234
  Warning: stdlib.Stdlib__Array.Stdlib__Array.227 depends on unknown value Stdlib__Array.234
  Warning: stdlib.Stdlib__Array.Stdlib__Array.227 depends on unknown value Stdlib__Array.234
  Warning: stdlib.Stdlib__Array.Stdlib__Array.237 depends on unknown value Stdlib__Array.243
  Warning: stdlib.Stdlib__Array.Stdlib__Array.237 depends on unknown value Stdlib__Array.243
  Warning: stdlib.Stdlib__Array.Stdlib__Array.237 depends on unknown value Stdlib__Array.243
  Warning: stdlib.Stdlib__Array.Stdlib__Array.245 depends on unknown value Stdlib__Array.277
  Warning: stdlib.Stdlib__Array.Stdlib__Array.245 depends on unknown value Stdlib__Array.277
  Warning: stdlib.Stdlib__Array.Stdlib__Array.245 depends on unknown value Stdlib__Array.277
  Warning: stdlib.Stdlib__Array.Stdlib__Array.245 depends on unknown value Stdlib__Array.276
  Warning: stdlib.Stdlib__Array.Stdlib__Array.245 depends on unknown value Stdlib__Array.276
  Warning: stdlib.Stdlib__Array.Stdlib__Array.281 depends on unknown value Stdlib__Array.307
  Warning: stdlib.Stdlib__Array.Stdlib__Array.281 depends on unknown value Stdlib__Array.307
  Warning: stdlib.Stdlib__Array.Stdlib__Array.326 depends on unknown value Stdlib__Array.329
  Warning: stdlib.Stdlib__Array.Stdlib__Array.326 depends on unknown value Stdlib__Array.329
  Warning: stdlib.Stdlib__Array.Stdlib__Array.326 depends on unknown value Stdlib__Array.329
  Warning: stdlib.Stdlib__Array.Stdlib__Array.326 depends on unknown value Stdlib__Array.329
  Warning: stdlib.Stdlib__Array.Stdlib__Array.326 depends on unknown value Stdlib__Array.329
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.125 depends on unknown value Stdlib__Bigarray.131
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.132 depends on unknown value Stdlib__Bigarray.138
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.152 depends on unknown value Stdlib__Bigarray.156
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.152 depends on unknown value Stdlib__Bigarray.156
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.216 depends on unknown value Stdlib__Bigarray.220
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.216 depends on unknown value Stdlib__Bigarray.220
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.221 depends on unknown value Stdlib__Bigarray.225
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.221 depends on unknown value Stdlib__Bigarray.225
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.236 depends on unknown value Stdlib__Bigarray.246
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.236 depends on unknown value Stdlib__Bigarray.246
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.275 depends on unknown value Stdlib__Bigarray.281
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.275 depends on unknown value Stdlib__Bigarray.280
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.275 depends on unknown value Stdlib__Bigarray.281
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.275 depends on unknown value Stdlib__Bigarray.280
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.282 depends on unknown value Stdlib__Bigarray.287
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.282 depends on unknown value Stdlib__Bigarray.288
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.282 depends on unknown value Stdlib__Bigarray.287
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.282 depends on unknown value Stdlib__Bigarray.288
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.300 depends on unknown value Stdlib__Bigarray.314
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.300 depends on unknown value Stdlib__Bigarray.314
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.300 depends on unknown value Stdlib__Bigarray.312
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.300 depends on unknown value Stdlib__Bigarray.312
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.361
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.360
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.359
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.361
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.360
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.353 depends on unknown value Stdlib__Bigarray.359
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.368
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.369
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.370
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.368
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.369
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.362 depends on unknown value Stdlib__Bigarray.370
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.400
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.400
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.398
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.396
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.398
  Warning: stdlib.Stdlib__Bigarray.Stdlib__Bigarray.383 depends on unknown value Stdlib__Bigarray.396
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.16 depends on unknown value Stdlib__Bytes.20
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.16 depends on unknown value Stdlib__Bytes.20
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.69 depends on unknown value Stdlib__Bytes.72
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.73 depends on unknown value Stdlib__Bytes.76
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.73 depends on unknown value Stdlib__Bytes.76
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.112 depends on unknown value Stdlib__Bytes.117
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.112 depends on unknown value Stdlib__Bytes.115
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.125 depends on unknown value Stdlib__Bytes.130
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.125 depends on unknown value Stdlib__Bytes.130
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.131 depends on unknown value Stdlib__Bytes.136
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.131 depends on unknown value Stdlib__Bytes.136
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.131 depends on unknown value Stdlib__Bytes.136
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.137 depends on unknown value Stdlib__Bytes.142
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.143 depends on unknown value Stdlib__Bytes.148
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.253 depends on unknown value Stdlib__Bytes.258
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.253 depends on unknown value Stdlib__Bytes.258
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.253 depends on unknown value Stdlib__Bytes.258
  Warning: stdlib.Stdlib__Bytes.Stdlib__Bytes.253 depends on unknown value Stdlib__Bytes.258
  Warning: stdlib.Stdlib__Digest.Stdlib__Digest.0 depends on unknown value Stdlib__Digest.6
  Warning: stdlib.Stdlib__Digest.Stdlib__Digest.0 depends on unknown value Stdlib__Digest.6
  Warning: stdlib.Stdlib__Digest.Stdlib__Digest.0 depends on unknown value Stdlib__Digest.6
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.26 depends on unknown value Stdlib__Dynarray.31
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.26 depends on unknown value Stdlib__Dynarray.31
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.36 depends on unknown value Stdlib__Dynarray.42
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.36 depends on unknown value Stdlib__Dynarray.42
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.45 depends on unknown value Stdlib__Dynarray.50
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.45 depends on unknown value Stdlib__Dynarray.50
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.51 depends on unknown value Stdlib__Dynarray.57
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.51 depends on unknown value Stdlib__Dynarray.57
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.58 depends on unknown value Stdlib__Dynarray.66
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.58 depends on unknown value Stdlib__Dynarray.66
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.337 depends on unknown value Stdlib__Dynarray.345
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.349 depends on unknown value Stdlib__Dynarray.356
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.349 depends on unknown value Stdlib__Dynarray.356
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.357 depends on unknown value Stdlib__Dynarray.365
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.357 depends on unknown value Stdlib__Dynarray.365
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.367 depends on unknown value Stdlib__Dynarray.375
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.367 depends on unknown value Stdlib__Dynarray.375
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.367 depends on unknown value Stdlib__Dynarray.375
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.377 depends on unknown value Stdlib__Dynarray.386
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.388 depends on unknown value Stdlib__Dynarray.397
  Warning: stdlib.Stdlib__Dynarray.Stdlib__Dynarray.596 depends on unknown value Stdlib__Dynarray.603
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.73 depends on unknown value Stdlib__Ephemeron.76
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.85 depends on unknown value Stdlib__Ephemeron.94
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.85 depends on unknown value Stdlib__Ephemeron.94
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.95 depends on unknown value Stdlib__Ephemeron.106
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.460 depends on unknown value Stdlib__Ephemeron.465
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.460 depends on unknown value Stdlib__Ephemeron.465
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.466 depends on unknown value Stdlib__Ephemeron.470
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.466 depends on unknown value Stdlib__Ephemeron.470
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.475 depends on unknown value Stdlib__Ephemeron.479
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.475 depends on unknown value Stdlib__Ephemeron.479
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.480 depends on unknown value Stdlib__Ephemeron.484
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.496 depends on unknown value Stdlib__Ephemeron.500
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.496 depends on unknown value Stdlib__Ephemeron.500
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.527 depends on unknown value Stdlib__Ephemeron.530
  Warning: stdlib.Stdlib__Ephemeron.Stdlib__Ephemeron.527 depends on unknown value Stdlib__Ephemeron.530
  Warning: stdlib.Stdlib__Filename.Stdlib__Filename.0 depends on unknown value Stdlib__Filename.5
  Warning: stdlib.Stdlib__Filename.Stdlib__Filename.0 depends on unknown value Stdlib__Filename.5
  Warning: stdlib.Stdlib__Float.Stdlib__Float.129 depends on unknown value Stdlib__Float.133
  Warning: stdlib.Stdlib__Float.Stdlib__Float.129 depends on unknown value Stdlib__Float.133
  Warning: stdlib.Stdlib__Float.Stdlib__Float.134 depends on unknown value Stdlib__Float.139
  Warning: stdlib.Stdlib__Float.Stdlib__Float.140 depends on unknown value Stdlib__Float.145
  Warning: stdlib.Stdlib__Float.Stdlib__Float.140 depends on unknown value Stdlib__Float.147
  Warning: stdlib.Stdlib__Float.Stdlib__Float.140 depends on unknown value Stdlib__Float.145
  Warning: stdlib.Stdlib__Float.Stdlib__Float.140 depends on unknown value Stdlib__Float.147
  Warning: stdlib.Stdlib__Float.Stdlib__Float.196 depends on unknown value Stdlib__Float.199
  Warning: stdlib.Stdlib__Float.Stdlib__Float.200 depends on unknown value Stdlib__Float.204
  Warning: stdlib.Stdlib__Float.Stdlib__Float.200 depends on unknown value Stdlib__Float.204
  Warning: stdlib.Stdlib__Float.Stdlib__Float.205 depends on unknown value Stdlib__Float.210
  Warning: stdlib.Stdlib__Float.Stdlib__Float.205 depends on unknown value Stdlib__Float.210
  Warning: stdlib.Stdlib__Float.Stdlib__Float.211 depends on unknown value Stdlib__Float.214
  Warning: stdlib.Stdlib__Float.Stdlib__Float.211 depends on unknown value Stdlib__Float.214
  Warning: stdlib.Stdlib__Float.Stdlib__Float.215 depends on unknown value Stdlib__Float.222
  Warning: stdlib.Stdlib__Float.Stdlib__Float.215 depends on unknown value Stdlib__Float.222
  Warning: stdlib.Stdlib__Float.Stdlib__Float.215 depends on unknown value Stdlib__Float.222
  Warning: stdlib.Stdlib__Float.Stdlib__Float.223 depends on unknown value Stdlib__Float.226
  Warning: stdlib.Stdlib__Float.Stdlib__Float.223 depends on unknown value Stdlib__Float.226
  Warning: stdlib.Stdlib__Float.Stdlib__Float.227 depends on unknown value Stdlib__Float.232
  Warning: stdlib.Stdlib__Float.Stdlib__Float.227 depends on unknown value Stdlib__Float.232
  Warning: stdlib.Stdlib__Float.Stdlib__Float.227 depends on unknown value Stdlib__Float.232
  Warning: stdlib.Stdlib__Float.Stdlib__Float.233 depends on unknown value Stdlib__Float.236
  Warning: stdlib.Stdlib__Float.Stdlib__Float.233 depends on unknown value Stdlib__Float.236
  Warning: stdlib.Stdlib__Float.Stdlib__Float.233 depends on unknown value Stdlib__Float.236
  Warning: stdlib.Stdlib__Float.Stdlib__Float.237 depends on unknown value Stdlib__Float.242
  Warning: stdlib.Stdlib__Float.Stdlib__Float.243 depends on unknown value Stdlib__Float.248
  Warning: stdlib.Stdlib__Float.Stdlib__Float.301 depends on unknown value Stdlib__Float.333
  Warning: stdlib.Stdlib__Float.Stdlib__Float.301 depends on unknown value Stdlib__Float.333
  Warning: stdlib.Stdlib__Float.Stdlib__Float.301 depends on unknown value Stdlib__Float.333
  Warning: stdlib.Stdlib__Float.Stdlib__Float.301 depends on unknown value Stdlib__Float.332
  Warning: stdlib.Stdlib__Float.Stdlib__Float.301 depends on unknown value Stdlib__Float.332
  Warning: stdlib.Stdlib__Float.Stdlib__Float.337 depends on unknown value Stdlib__Float.363
  Warning: stdlib.Stdlib__Float.Stdlib__Float.337 depends on unknown value Stdlib__Float.363
  Warning: stdlib.Stdlib__Float.Stdlib__Float.378 depends on unknown value Stdlib__Float.381
  Warning: stdlib.Stdlib__Float.Stdlib__Float.378 depends on unknown value Stdlib__Float.381
  Warning: stdlib.Stdlib__Float.Stdlib__Float.378 depends on unknown value Stdlib__Float.381
  Warning: stdlib.Stdlib__Float.Stdlib__Float.407 depends on unknown value Stdlib__Float.412
  Warning: stdlib.Stdlib__Float.Stdlib__Float.407 depends on unknown value Stdlib__Float.412
  Warning: stdlib.Stdlib__Float.Stdlib__Float.413 depends on unknown value Stdlib__Float.418
  Warning: stdlib.Stdlib__Float.Stdlib__Float.413 depends on unknown value Stdlib__Float.418
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.57 depends on unknown value Stdlib__Hashtbl.73
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.57 depends on unknown value Stdlib__Hashtbl.72
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.83 depends on unknown value Stdlib__Hashtbl.92
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.107 depends on unknown value Stdlib__Hashtbl.112
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.107 depends on unknown value Stdlib__Hashtbl.112
  Warning: stdlib.Stdlib__Hashtbl.Stdlib__Hashtbl.114 depends on unknown value Stdlib__Hashtbl.127
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.19 depends on unknown value Stdlib__Iarray.22
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.23 depends on unknown value Stdlib__Iarray.27
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.23 depends on unknown value Stdlib__Iarray.27
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.28 depends on unknown value Stdlib__Iarray.34
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.28 depends on unknown value Stdlib__Iarray.34
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.35 depends on unknown value Stdlib__Iarray.43
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.35 depends on unknown value Stdlib__Iarray.43
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.35 depends on unknown value Stdlib__Iarray.43
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.44 depends on unknown value Stdlib__Iarray.47
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.44 depends on unknown value Stdlib__Iarray.47
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.48 depends on unknown value Stdlib__Iarray.54
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.48 depends on unknown value Stdlib__Iarray.54
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.48 depends on unknown value Stdlib__Iarray.54
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.66 depends on unknown value Stdlib__Iarray.71
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.72 depends on unknown value Stdlib__Iarray.83
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.72 depends on unknown value Stdlib__Iarray.83
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.86 depends on unknown value Stdlib__Iarray.91
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.170 depends on unknown value Stdlib__Iarray.177
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.170 depends on unknown value Stdlib__Iarray.177
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.170 depends on unknown value Stdlib__Iarray.177
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.180 depends on unknown value Stdlib__Iarray.187
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.180 depends on unknown value Stdlib__Iarray.187
  Warning: stdlib.Stdlib__Iarray.Stdlib__Iarray.180 depends on unknown value Stdlib__Iarray.187
  Warning: stdlib.Stdlib__Lexing.Stdlib__Lexing.43 depends on unknown value Stdlib__Lexing.53
  Warning: stdlib.Stdlib__Lexing.Stdlib__Lexing.43 depends on unknown value Stdlib__Lexing.53
  Warning: stdlib.Stdlib__Pqueue.Stdlib__Pqueue.57 depends on unknown value Stdlib__Pqueue.60
  Warning: stdlib.Stdlib__Pqueue.Stdlib__Pqueue.57 depends on unknown value Stdlib__Pqueue.60
  Warning: stdlib.Stdlib__Printexc.Stdlib__Printexc.90 depends on unknown value Stdlib__Printexc.94
  Warning: stdlib.Stdlib__Printexc.Stdlib__Printexc.90 depends on unknown value Stdlib__Printexc.94
  Warning: stdlib.Stdlib__Printexc.Stdlib__Printexc.101 depends on unknown value Stdlib__Printexc.105
  Warning: stdlib.Stdlib__Printexc.Stdlib__Printexc.101 depends on unknown value Stdlib__Printexc.105
  Warning: stdlib.Stdlib__Random.Stdlib__Random.18 depends on unknown value Stdlib__Random.23
  Warning: stdlib.Stdlib__Random.Stdlib__Random.18 depends on unknown value Stdlib__Random.23
  Warning: stdlib.Stdlib__Random.Stdlib__Random.38 depends on unknown value Stdlib__Random.43
  Warning: stdlib.Stdlib__Random.Stdlib__Random.38 depends on unknown value Stdlib__Random.43
  Warning: stdlib.Stdlib__Scanf.Stdlib__Scanf.291 depends on unknown value Stdlib__Scanf.300
  Warning: stdlib.Stdlib__String.Stdlib__String.44 depends on unknown value Stdlib__String.47
  Warning: stdlib.Stdlib__String.Stdlib__String.48 depends on unknown value Stdlib__String.51
  Warning: stdlib.Stdlib__String.Stdlib__String.48 depends on unknown value Stdlib__String.51
  Warning: stdlib.Stdlib__String.Stdlib__String.165 depends on unknown value Stdlib__String.170
  Warning: stdlib.Stdlib__String.Stdlib__String.165 depends on unknown value Stdlib__String.170
  Warning: stdlib.Stdlib__String.Stdlib__String.165 depends on unknown value Stdlib__String.170
  Warning: stdlib.Stdlib__String.Stdlib__String.165 depends on unknown value Stdlib__String.170
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__String.Stdlib__String.244 depends on unknown value Stdlib__String.274
  Warning: stdlib.Stdlib__Weak.Stdlib__Weak.37 depends on unknown value Stdlib__Weak.42
  Warning: stdlib.Stdlib__Weak.Stdlib__Weak.79 depends on unknown value Stdlib__Weak.81
  Warning: stdlib.Stdlib__Weak.Stdlib__Weak.79 depends on unknown value Stdlib__Weak.81
