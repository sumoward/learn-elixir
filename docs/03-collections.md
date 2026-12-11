# 3. Recursion, Enum and Stream

Compare [Text.count/1 and Text.ids/1](../lib/learn_elixir/lessons/text.ex)
and run `mix lesson text`.

The recursive counter matches `[]` to finish or `[_head | tail]` to
advance. Its last operation is a recursive call with an updated accumulator,
so the VM can reuse the stack frame. `Enum` functions instead do their
work eagerly. A `Stream` describes how to produce values on demand.

```elixir
ids = Stream.iterate(1, &(&1 + 1))
Enum.take(ids, 3)
# [1, 2, 3]
Enum.take(ids, 0)
# []
```

The stream has no end, but `Enum.take/2` stops asking for values once it has
enough. Don't call `Enum.to_list/1` on this infinite stream. Try mapping over it
with `Stream.map(ids, &(&1 * 10))` before taking three items.
