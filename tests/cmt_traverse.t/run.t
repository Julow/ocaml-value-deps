  $ bash test.sh <<EOF
  > let f x = x
  > let y = f 42
  > EOF
  Test.0 (f test.ml:1): 
  Test.2 (y test.ml:2): Test.0
  

  $ bash test.sh <<EOF
  > let { contents = _ } = ref 42
  > EOF
  (everything): [intf]Stdlib.208
  

  $ bash test.sh <<EOF
  > let (let*) = Result.bind
  > let x = let* () = Ok () in Ok ()
  > EOF
  Test.0 (let* test.ml:1): [intf]Stdlib__Result.10
  Test.1 (x test.ml:2): Test.0
  

  $ bash test.sh <<EOF
  > open Result.Syntax
  > let x = let* () = Ok () in Ok ()
  > EOF
  (everything): Stdlib.Result.Syntax
  Test.0 (x test.ml:2): [intf]Stdlib__Result.26
  

  $ bash test.sh <<EOF
  > module M = Map.Make (String)
  > EOF
  (everything): Stdlib.Map.Make Stdlib.String
  

Local modules:

  $ bash test.sh <<EOF
  > let f () =
  >   let module M = Map.Make (String) in
  >   M.empty
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib__Map.5 Stdlib.String Stdlib.Map.Make
  

  $ bash test.sh <<EOF
  > let f () =
  >   let module M = struct let x = 42 let y = Int.max_int end in
  >   M.x + M.y
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib.46 [intf]Stdlib__Int.13
  

Externals:

  $ bash test.sh <<EOF
  > external id : 'a -> 'a = "%identity"
  > let x = id 42
  > EOF
  Test.0 (id test.ml:1): 
  Test.1 (x test.ml:2): Test.0
  

Local bindings:

  $ bash test.sh <<EOF
  > let f x =
  >   let y = 0 in
  >   match x, Some y with
  >   | 0, Some y'' -> y''
  >   | x', Some y' -> x' + y'
  >   | x'', None -> x''
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib.46
  

  $ bash test.sh <<EOF
  > let f () =
  >   let x = Result.bind in
  >   let y = x in
  >   y
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib__Result.10
  

For loops:

  $ bash test.sh <<EOF
  > let f () =
  >   let r = ref 0 in
  >   for i = 0 to 42 do r := i; done;
  >   r
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib.210 [intf]Stdlib.208
  

Modules:

  $ bash test.sh <<EOF
  > module M : sig val x : int end = struct let x = 1 end
  > let y = M.x
  > EOF
  Test.0 (x test.ml:1): 
  Test.1 (x test.ml:1): 
  Test.3 (y test.ml:2): Test.1
  

Default arguments:

  $ bash test.sh <<EOF
  > let f ?(def = Result.bind) () = def
  > EOF
  Test.0 (f test.ml:1): [intf]Stdlib__Result.10
  

Toplevel:

  $ bash test.sh <<EOF
  > let () =
  >   let _ = Result.bind in
  >   ()
  > EOF
  (everything): [intf]Stdlib__Result.10
  
