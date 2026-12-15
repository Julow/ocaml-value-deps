  $ dune build @install

  $ ocaml-value-deps archives test.a
  Traversing _build/install/default/lib/test/a/a.cma
  A: A__A2 A__A1 A
  A__A1: Stdlib CamlinternalFormatBasics A__A1 A
  A__A2: Stdlib CamlinternalFormatBasics A__A2 A__A1 A
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ ocaml-value-deps archives test.b
  Traversing _build/install/default/lib/test/a/a.cma
  A: A__A2 A__A1 A
  A__A1: Stdlib CamlinternalFormatBasics A__A1 A
  A__A2: Stdlib CamlinternalFormatBasics A__A2 A__A1 A
  
  Traversing _build/install/default/lib/test/b/b.cma
  B: Stdlib CamlinternalFormatBasics B A__A2 A__A1 A
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
