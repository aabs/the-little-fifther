#pagebreak()

= 8 · Fifth Syntax for RDF Graphs

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How do we declare IRI namespaces in Fifth so triple resources are not written as raw strings?
], [
Use aliases for vocabulary and domain IRIs:
```
alias k as <http://example.com/kitchen#>;
alias rdf as <http://www.w3.org/1999/02/22-rdf-syntax-ns#>;
alias rdfs as <http://www.w3.org/2000/01/rdf-schema#>;
```
])

#Frame([
What does one correctly formed triple look like when subject and predicate are IRIs?
], [
A resource-to-resource statement:
```
locationFact: triple = <k:Flour, k:isIn, k:Pantry>;
```
])

#Frame([
Can object values still be literals when that is what the fact means?
], [
Yes. RDF allows literal objects for data values:
```
quantityFact: triple = <k:Flour, k:grams, 500>;
```
])

#Frame([
How do we build a small graph literal with IRIs and typed facts together?
], [
```
kitchen: graph = @<
  <k:Flour, rdf:type, k:Ingredient>;
  <k:Flour, rdfs:label, "Flour">;
  <k:Flour, k:isIn, k:Pantry>;
  <k:Flour, k:grams, 500>;
>;
```
])

#Frame([
How do we add more facts incrementally once the graph exists?
], [
```
kitchen += <k:Sugar, rdf:type, k:Ingredient>;
kitchen += <k:Sugar, k:isIn, k:Pantry>;
kitchen += <k:Sugar, k:grams, 200>;
```
])

#Frame([
How can graph composition keep data-building code modular?
], [
Build focused subgraphs, then merge:
```
inventory: graph = @< <k:Salt, k:grams, 50>; >;
kitchen = kitchen + inventory;
```
])

#Frame([
Where does persistence fit once our in-memory graph looks correct?
], [
Persist to a store after validation:
`myStore += kitchen;`
This separates local shaping of data from remote writes.
])

#Frame([
How do named-graph ideas influence how we structure Fifth graph workflows?
], [
Keep cohesive fact sets grouped by purpose or source (inventory import, recipe authoring, inferred facts). That makes provenance and retrieval clearer.
])

#Frame([
What common mistake are we now explicitly avoiding in all examples?
], [
Using plain strings as RDF resources. Entity nodes and predicates should be IRIs (often via aliases), while literals are reserved for data values.
])

