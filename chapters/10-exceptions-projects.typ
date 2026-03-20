#pagebreak()

= 10 · Exceptions, Projects, and CLI

#v(1.2em)

#import "shared.typ": Frame

#Frame(50, [
Exceptions?
], [
Use `try/catch/finally` blocks to handle runtime errors.
])

#Frame(51, [
Project files?
], [
`.5thproj` MSBuild projects with `Sdk="Fifth.Sdk"`, target `net8.0`, and normal `dotnet build/run`.
])

#Frame(52, [
Command line?
], [
`fifthc` supports `build`, `run`, `lint` and diagnostics flags.
])

#Frame(53, [
Hello Fifth?
], [
```
main(): int {
  print("Hello, kitchen!");
  return 0;
}
```
])

