  $ dune build @install

  $ ocaml-value-deps lookup Test.x test
  Resolving test.Test.Test.4
  test:
    { lib_deps = [];
      units =
      Test:
        { cu_deps = ["Test"];
          values = { (Test.4 { loc = "x" test.ml:9; val_deps = [] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ ocaml-value-deps lookup Test.M.y test
  Resolving test.Test.Test.1
  test:
    { lib_deps = [];
      units =
      Test:
        { cu_deps = ["Test"];
          values =
          { (Test.1 { loc = "y" test.ml:4; val_deps = [] })
           (Test.4 { loc = "x" test.ml:9; val_deps = [Test.1] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ ocaml-value-deps lookup Test.T2.z test
  Resolving test.Test__Test2.Test__Test2.1
  test:
    { lib_deps = [];
      units =
      Test:
        { cu_deps = ["Test__Test2"; "Test__"; "Test"];
          values =
          {
           (Test.4 { loc = "x" test.ml:9; val_deps = [Test__Test2.1; Test.1] }) };
          cu_val_deps = [Test__.Test2]; approx = None }
      Test__:
        { cu_deps = ["Test__Test2"; "Test__"]; values = { };
          cu_val_deps = [Test__Test2]; approx = None }
      Test__Test2:
        { cu_deps = ["Test__Test2"; "Test__"];
          values = { (Test__Test2.1 { loc = "z" test2.ml:2; val_deps = [] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

