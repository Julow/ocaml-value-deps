(lang dune 3.20)

(name ocaml-value-deps)

(generate_opam_files true)

(authors "Jules Aguillon <jules@j3s.fr>")

(maintainers "Jules Aguillon <jules@j3s.fr>")

(license MIT)

(source
 (github Julow/ocaml-value-deps))

(package
 (name ocaml-value-deps)
 (synopsis "Compute dependencies between OCaml libraries value per value")
 (depends
  (ocaml
   (= 5.4.1))
  ocamlfind
  ppx_deriving
  cmdliner))
