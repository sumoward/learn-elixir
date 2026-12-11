defmodule LearnElixir.LessonTest do
  use ExUnit.Case

  import ExUnit.CaptureIO

  test "topic demos explain their results" do
    for {lesson, label} <- [
          {"matching", "Guard rejected the ID"},
          {"text", "infinite stream"},
          {"data", "String.Chars protocol renders job #1"},
          {"mailbox", "Reply from a spawned process"},
          {"macros", "Nonempty list skips it"}
        ] do
      assert capture_io(fn -> Mix.Tasks.Lesson.run([lesson]) end) =~ label
    end
  end

  @tag capture_log: true
  test "showcase prints results and demonstrates isolated restart" do
    output = capture_io(fn -> LearnElixir.Showcase.run() end)
    assert output =~ "Results in submission order"
    assert output =~ ~s("hello" => 2)
    assert output =~ "Crash reason: :demo_crash"
    assert output =~ "Same name, new PID:"
    assert output =~ "Replacement queue starts empty: []"
    assert output =~ "Sibling keeps its PID: true"
    assert output =~ "Pending sibling job IDs: [4]"
  end

  test "an unknown lesson gives a usage hint" do
    assert_raise Mix.Error, ~r/see mix help lesson/, fn -> Mix.Tasks.Lesson.run(["missing"]) end
  end
end
