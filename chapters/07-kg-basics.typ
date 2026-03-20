#pagebreak()

= 7 · Knowledge Graph Basics

#v(1.2em)

#import "shared.typ": Frame

#Frame([
Which built-in Fifth concepts make knowledge-graph programming feel native instead of bolted on?
], [
Yes: *graph*, *triple*, *store*, *query* are built-in primitives.
])

#Frame([
What exactly is a triple, and why is it the atomic unit of graph knowledge?
], [
A fact: `<subject, predicate, object>`.
])

#Frame([
How do we build a graph literal that captures multiple related kitchen facts?
], [
```
g: graph = @<
  <"flour", "isIn", "pantry">;
  <"flour", "grams", 500>;
>;
```
])

#Frame([
Why does Fifth use the `@< ... >` notation, and what does it signal to readers?
], [
A *TriG literal* block—multi-line graph literal.
])

#Frame([
Where does graph data live when we need persistence beyond one program run?
], [
A place to persist graphs: `myStore: store = sparql_store(<http://localhost:8080/graphdb>);`
])

#Frame([
How should we decide whether to keep data as plain values or elevate it to triples?
], [
Use plain values for temporary computation. Use triples when relationships, provenance, or queryability across entities is important.
])

#Frame([
What is the learning milestone in this chapter before moving on?
], [
You should be able to explain a triple, write a graph literal, and describe how a store differs from an in-memory variable.
])

#Frame([
How does this foundation prepare us for graph operators and querying?
], [
Once facts are represented as triples in a graph, operators combine or refine those facts, and queries retrieve patterns from them.
])

