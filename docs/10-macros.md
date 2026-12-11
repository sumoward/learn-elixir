# 10. Macros and quoted syntax

Read [Macros.when_empty/2](../lib/learn_elixir/lessons/macros.ex) and run
`mix lesson macros`.

Functions receive values; macros receive the code's abstract syntax tree
(AST) and return code to compile. `quote` builds syntax and `unquote`
inserts the supplied expression into it. Here, the body lands inside an
`if`, so it isn't evaluated if the list is nonempty.

```elixir
require LearnElixir.Lessons.Macros, as: Macros
Macros.when_empty([], do: :ready)
Macros.when_empty([:job], do: raise("never runs"))
quote do: 1 + 2
# {:+, [context: Elixir, imports: ...], [1, 2]} (metadata may vary)
```

Prefer ordinary functions or built-in conditionals for real code here;
the macro exists to show how conditional evaluation works.
