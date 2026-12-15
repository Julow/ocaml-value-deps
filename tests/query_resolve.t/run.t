  $ dune build @install

  $ value_deps lookup Test.x test
  Resolving test.Test.Test.4
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: test.Test.Test.1 depends on unknown value [intf]Stdlib.46
  Warning: test.Test.Test.4 depends on unknown value [intf]Stdlib.46

  $ value_deps lookup Test.M.y test
  Resolving test.Test.Test.1
  test.Test.Test.4
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: test.Test.Test.1 depends on unknown value [intf]Stdlib.46
  Warning: test.Test.Test.4 depends on unknown value [intf]Stdlib.46

  $ value_deps lookup Test.T2.z test
  Resolving test.Test__Test2.Test__Test2.1
  test.Test.*
  test.Test__.*
  test.Test.Test.4
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: test.Test.Test.1 depends on unknown value [intf]Stdlib.46
  Warning: test.Test.Test.4 depends on unknown value [intf]Stdlib.46

