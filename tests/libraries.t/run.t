  $ dune build @install

  $ find _build/install -type d
  _build/install
  _build/install/default
  _build/install/default/lib
  _build/install/default/lib/test
  _build/install/default/lib/test/c
  _build/install/default/lib/test/a
  _build/install/default/lib/test/b

  $ value_deps analyze test.b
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
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [A.10] })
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
          values = { (C.0 { loc = "x" c/c.ml:1; val_deps = [] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps analyze test.a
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
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [A.10] })
           (A.11 { loc = "r" a/a.ml:18; val_deps = [A.9] })
           (A.12 { loc = "f" a/a.ml:20; val_deps = [A.9] })
           (A.13 { loc = "g" a/a.ml:22; val_deps = [A.12] })
           (A.14 { loc = "h" a/a.ml:22; val_deps = [A.12] }) };
          cu_val_deps = [A.9; M; Stdlib.Map.Make; Stdlib.String]; approx = None
          }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps lookup test.b
  test.a.A.* -> test.b.B.* test.b.B.B.4
  test.a.A.A.0 -> test.a.A.A.1 test.a.A.A.4 test.b.B.B.0
  test.a.A.A.1 -> test.b.B.B.3
  test.a.A.A.2 -> test.a.A.A.4
  test.a.A.A.4 -> test.a.A.A.6 test.b.B.B.1 test.b.B.B.4
  test.a.A.A.9 -> test.a.A.* test.a.A.A.11 test.a.A.A.12
  test.a.A.A.12 -> test.a.A.A.13 test.a.A.A.14
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: test.a.A.A.1 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.4 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.9 depends on unknown value A.10
  Warning: test.b.B.B.5 depends on unknown value [intf]C.0
