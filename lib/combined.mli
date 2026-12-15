val analyze_libraries :
  Library_deps.t -> Cmt_cache.t -> libs:(string * string list) list -> Deps.t
(** Analyze the dependency graph of the findlib libraries [libs] with the best
    precision possible. [libs] is the output of [Library_deps.ancestor_map].
    Reads [.cma] files. *)
