#pagebreak()

= 7 · Knowledge Graph Basics

#v(1.2em)

#import "shared.typ": Frame

#Frame(36, [
Fifth has knowledge graphs?
], [
Yes: *graph*, *triple*, *store*, *query* are built-in primitives.
])

#Frame(37, [
What is a triple?
], [
A fact: `<subject, predicate, object>`.
])

#Frame(38, [
Make a graph?
], [
```
g: graph = @<
  <"flour", "isIn", "pantry">;
  <"flour", "grams", 500>;
>;
```
])

#Frame(39, [
Why `@< ... >`?
], [
A *TriG literal* block—multi-line graph literal.
])

#Frame(40, [
What about a store?
], [
A place to persist graphs: `myStore: store = sparql_store(<http://localhost:8080/graphdb>);`
])

