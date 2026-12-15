# Compute dependencies between OCaml libraries value by value

This is an early prototype and it's still a work in progress.

## Blind spots

The tool cannot see some kinds of dependencies:

- Conditional compilation (eg. the implementation of a module is chosen at compile time with a Dune rule).
- Depexts (eg. not every dependency is installed, which might not all be co-installable).
- Dune library variants (eg. like conditional compilation but could be detected).
- Other versions of a package (eg. the dependency graph can be different between two versions of the same package).

For these reasons, it might return false negatives.
