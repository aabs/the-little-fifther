#pagebreak()

= 9 · Queries, TriG Blocks, and Stores

#v(1.2em)

#import "shared.typ": Frame

#Frame(45, [
How do we ask the graph?
], [
With a *query literal*: `?< SELECT ... >` (SPARQL inside).
])

#Frame(46, [
Find pantry items?
], [
```
q: query = ?<
  SELECT ?item WHERE { ?item "isIn" "pantry" }
>;
```
])

#Frame(47, [
Run it where?
], [
On a *store* or a *graph* via *query application*.
])

#Frame(48, [
Query application?
], [
`results = q <- myStore;` or `q <- kitchen;`
])

#Frame(49, [
Parameterize queries?
], [
Bind program values to query slots (`age`, `name`) via literal embedding semantics.
])

