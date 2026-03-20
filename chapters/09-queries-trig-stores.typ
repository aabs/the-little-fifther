#pagebreak()

= 9 · Querying Graphs and Stores

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How does SPARQL query thinking map into Fifth query literals?
], [
You still write graph patterns. Fifth just embeds the SPARQL text directly in a `query` value.
])

#Frame([
How do we declare namespaces inside a query so IRIs stay readable and correct?
], [
Use `PREFIX` declarations in the query text:
```
q: query = ?<
  PREFIX k: <http://example.com/kitchen#>
  SELECT ?item WHERE { ?item k:isIn k:Pantry . }
>;
```
])

#Frame([
What query retrieves all ingredients in the pantry using IRIs rather than string resources?
], [
```
pantryItems: query = ?<
  PREFIX k: <http://example.com/kitchen#>
  PREFIX rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#>
  SELECT ?item
  WHERE {
    ?item rdf:type k:Ingredient .
    ?item k:isIn k:Pantry .
  }
>;
```
])

#Frame([
Where can we run a Fifth query value, and when should we choose each option?
], [
Run on an in-memory graph for local transforms, or on a store for shared persisted data:
`results = pantryItems <- kitchen;`
`results = pantryItems <- myStore;`
])

#Frame([
How do we ask richer questions by matching relationship paths, not just one triple?
], [
Add multiple pattern lines that share variables. SPARQL joins by variable name, which makes relationship traversal declarative.
])

#Frame([
Can we show a relationship query that mirrors examples from the KG series style?
], [
```
needsForBread: query = ?<
  PREFIX k: <http://example.com/kitchen#>
  SELECT ?ingredient
  WHERE {
    k:Bread k:needs ?ingredient .
  }
>;
```
])

#Frame([
How should we think about named graphs when querying stores at scale?
], [
Named graphs let you scope and annotate subsets of data. Use them for provenance, versioned imports, and retrieving domain-specific slices.
])

#Frame([
What practical habit keeps query code safe and maintainable as it grows?
], [
Keep reusable query templates, avoid hard-coding many values into text, and bind external values through the language/runtime parameter mechanisms.
])

#Frame([
What is the key conceptual win of SPARQL pattern matching for learners?
], [
You describe the *shape* of facts you want, rather than manually walking data structures step by step.
])

