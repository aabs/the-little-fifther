#pagebreak()

= 9 · Queries, TriG Blocks, and Stores

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How does Fifth let us ask graph-shaped questions directly in source code?
], [
With a *query literal*: `?< SELECT ... >` (SPARQL inside).
])

#Frame([
What is a concrete query for retrieving every item located in the pantry?
], [
```
q: query = ?<
  SELECT ?item WHERE { ?item "isIn" "pantry" }
>;
```
])

#Frame([
Where can a query execute, and how does that affect the scope of results?
], [
On a *store* or a *graph* via *query application*.
])

#Frame([
What does query application syntax look like when targeting a store or in-memory graph?
], [
`results = q <- myStore;` or `q <- kitchen;`
])

#Frame([
How do we make one query reusable across many inputs without duplicating query text?
], [
Bind program values to query slots (`age`, `name`) via literal embedding semantics.
])

#Frame([
Why keep queries embedded near the code that consumes their results?
], [
It improves readability and maintainability: the data request and downstream logic remain close, reducing context switching and mistakes.
])

#Frame([
How should beginners validate that a query behaves as expected?
], [
Start with a tiny known dataset, run the query, inspect results, then enlarge the graph gradually while checking edge cases.
])

#Frame([
What conceptual shift happens when moving from list comprehensions to SPARQL queries?
], [
You move from iterating explicit in-memory collections to declaring graph patterns and letting the query engine find matching bindings.
])

