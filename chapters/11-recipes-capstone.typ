#pagebreak()

= 11 · Recipe Knowledge: A Capstone

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How can we represent a recipe so both humans and query engines can reason about it?
], [
As a graph: needs, quantities, and locations.
])

#Frame([
Why do we define namespace aliases before writing many triples in a capstone example?
], [
```
alias x as <http://example.com/kitchen#>;
alias rdf as <http://www.w3.org/1999/02/22-rdf-syntax-ns#>;
```
])

#Frame([
What does an end-to-end example look like that creates data, persists it, and queries it?
], [
```
myStore: store = sparql_store(<http://localhost:8080/graphdb>);

kitchen: graph = @<
  <"flour", "grams", 500> ;
  <"sugar", "grams", 200> ;
  <"salt",  "grams", 50> ;
  <"flour", "isIn", "pantry"> ;
  <"sugar", "isIn", "pantry"> ;
> ;

recipe: graph = @<
  <"bread", "needs", "flour"> ;
  <"bread", "needs", "salt"> ;
  <"bread", "needs", "water"> ;
> ;

// persist
myStore += kitchen + recipe;

// ask: what does bread need?
needs: query = ?< SELECT ?i WHERE { "bread" "needs" ?i } >;
items = needs <- myStore;
```
])

#Frame([
How should we interpret the capstone as a pattern we can reuse in other domains?
], [
The pattern is stable: model entities as triples, enrich with relationships, persist in a store, and query for decisions. Swap kitchen terms for healthcare, finance, or logistics.
])

#Frame([
What is one useful extension exercise after finishing this chapter?
], [
Add quantities and units to the `needs` relation, then write a query that finds missing ingredients for one recipe against pantry inventory.
])

#Frame([
How can we improve trust in graph results as projects grow?
], [
Introduce validation checks, test queries against fixture graphs, and version your vocabularies so schema and data changes stay controlled.
])

#Frame([
What does "done" look like for this little journey through Fifth?
], [
You can read and write Fifth syntax, explain key language concepts, and build a meaningful graph-backed program that answers real questions.
])

