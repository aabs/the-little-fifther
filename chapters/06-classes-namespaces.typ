#pagebreak()

= 6 · Classes and Namespaces

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How do classes help when scalar values are no longer enough to model our domain?
], [
Classes bundle related fields into a named, reusable type. Define properties and optional methods inside braces. This keeps domain concepts like `Item` or `Recipe` coherent as data structures grow more complex.
])

#Frame([
What is a minimal class that models one ingredient with both identity and quantity?
], [
```
class Item {
  Name: string;
  Grams: float;
}
```
])

#Frame([
How do we construct an instance so later code can pass rich objects around?
], [
```
flour: Item = new Item { Name = "flour", Grams = 500.0 };
```
])

#Frame([
Why do namespaces and aliases matter especially in graph-heavy programs?
], [
RDF IRIs like `http://www.w3.org/1999/02/22-rdf-syntax-ns#type` are globally unambiguous but very verbose in code. Namespace aliases give short, stable local names that keep triple code readable while preserving full global identity.
])

#Frame([
What does a namespace alias declaration look like in practice?
], [
```
alias x as <http://example.com/kitchen#>;
```
])

#Frame([
How do classes and graph data complement rather than compete with each other?
], [
Classes are useful for in-memory behavior and typed APIs; graphs are useful for semantic relationships and queryability. Fifth lets you move between both representations.
])

#Frame([
What naming convention keeps namespace-heavy code readable for new contributors?
], [
Use short, stable aliases for common vocabularies, keep them near the top of a file, and prefer descriptive predicate names in triples.
])

