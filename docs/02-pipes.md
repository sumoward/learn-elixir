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

This tokenizer is a teaching example, not an implementation of the full
[Unicode word-boundary rules (UAX #29)](https://www.unicode.org/reports/tr29/#Word_Boundaries).
For example, it counts `room1️⃣` as `room1` rather than treating the keycap
as a separate emoji. For real-world text, use a Unicode word segmentation
library rather than this regex or whitespace splitting with `String.split/1`.

```elixir
text = "Code, CODE!"
normalized = String.downcase(text)
{text, normalized}
# {"Code, CODE!", "code, code!"}
```

Rewrite the pipeline as nested calls. Which version makes the order of the
steps easier to see?
