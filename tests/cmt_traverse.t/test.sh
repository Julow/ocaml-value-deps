# Compile the code in stdin and compute its dependencies

set -e

( cd lib/test
  cat > test.ml
  ocamlc -bin-annot test.ml
  ocamlmklib -o test test.cmo )

OCAMLPATH="`pwd`/lib:$OCAMLPATH" ocaml-value-deps values test
