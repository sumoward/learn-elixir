# 2. Pipes and immutable data

Read [Text.frequencies/1](../lib/learn_elixir/lessons/text.ex) and run
`mix lesson text`.

`value |> fun(arg)` means `fun(value, arg)`. The word-count pipeline
lowercases the string (including Greek final sigma), normalizes equivalent
Unicode spellings, finds tokens that start with letters or numbers and may
contain combining marks, then counts those tokens. Standalone marks do not
start words.
Each step returns a new value; none changes the input string. An
Elixir variable can be rebound, but the original value cannot be mutated.

```elixir
text = "Code, CODE!"
normalized = String.downcase(text)
{text, normalized}
# {"Code, CODE!", "code, code!"}
```

Rewrite the pipeline as nested calls. Which version makes the order of the
steps easier to see?
