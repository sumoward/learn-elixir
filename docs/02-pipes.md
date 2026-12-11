# 2. Pipes and immutable data

Read [Text.frequencies/1](../lib/learn_elixir/lessons/text.ex) and run
`mix lesson text`.

`value |> fun(arg)` means `fun(value, arg)`. The word-count pipeline
finds tokens made of letters and numbers. Combining marks can extend letters
but not numbers, so the marks in a keycap like `1️⃣` separate the digit from
any word that follows it. It then lowercases and normalizes each token before
counting it. Lowercasing one token at a time gives Greek
sigma the right context even when words are separated only by punctuation.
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
