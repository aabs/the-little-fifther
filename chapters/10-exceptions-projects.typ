#pagebreak()

= 10 · Exceptions, Projects, and CLI

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How does Fifth handle runtime failure so programs can recover gracefully?
], [
Use `try/catch/finally` blocks to handle runtime errors.
])

#Frame([
What project file shape does a real Fifth application use in practice?
], [
`.5thproj` MSBuild projects with `Sdk="Fifth.Sdk"`, target `net8.0`, and normal `dotnet build/run`.
])

#Frame([
Which command-line workflow supports quick edit-run-debug loops while learning?
], [
`fifthc` supports `build`, `run`, `lint` and diagnostics flags.
])

#Frame([
What is a minimal complete program with an explicit return value?
], [
```
main(): int {
  print("Hello, kitchen!");
  return 0;
}
```
])

#Frame([
Why learn project and CLI basics in a language book focused on concepts?
], [
Because learning accelerates when examples are executable. Build tools turn abstract syntax into concrete feedback.
])

#Frame([
What is a practical exception-handling habit for graph code?
], [
Wrap store I/O and external endpoint calls in `try/catch`, log context-rich errors, and keep transformation logic separate from transport concerns.
])

#Frame([
How do these operational skills connect to the capstone chapter?
], [
You will combine language features with runnable project structure, then build and query a full recipe knowledge graph end to end.
])

