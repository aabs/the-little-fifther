#pagebreak()

= 8 · Triples and Graph Operations

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How do we incrementally grow a graph when new facts arrive at runtime?
], [
`g += <"sugar", "grams", 200>;`
])

#Frame([
How can two graph fragments be composed into one larger knowledge view?
], [
`kitchen: graph = g + @< <"salt", "grams", 50>; >;`
])

#Frame([
What does persistence look like once we trust the graph state we built in memory?
], [
`myStore += kitchen;`  // Transparent persistence.
])

#Frame([
How do graph subtraction or difference operations help maintain clean knowledge?
], [
Use graph operators as supported by the runtime; keep facts tidy.
])

#Frame([
Why is it useful to think of graph operations as data algebra?
], [
Because each operation has predictable meaning: add facts, combine sets, remove facts. This makes transformations easy to reason about and test.
])

#Frame([
What practical workflow should we follow when mutating graphs in production code?
], [
Build in-memory, validate assumptions, then persist to store. This minimizes accidental bad writes and makes debugging simpler.
])

#Frame([
What should a reader be able to do before moving to query literals?
], [
Add triples, merge graphs, and persist final results confidently so query behavior reflects intentional data shape.
])

