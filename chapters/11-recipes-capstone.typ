#pagebreak()

= 11 · Recipe Knowledge: A Capstone

#v(1.2em)

#import "shared.typ": Frame

#Frame(54, [
Represent a recipe?
], [
As a graph: needs, quantities, and locations.
])

#Frame(55, [
Define namespaces?
], [
```
alias x as <http://example.com/kitchen#>;
alias rdf as <http://www.w3.org/1999/02/22-rdf-syntax-ns#>;
```
])

#Frame(56, [
A full example?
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

#Frame(57, [
And next?
], [
Build tooling, validate data, and publish your kitchen as a knowledge graph.
])

