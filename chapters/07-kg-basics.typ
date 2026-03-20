#pagebreak()

= 7 · RDF and Semantic Web Foundations

#v(1.2em)

#import "shared.typ": Frame

#Frame([
Before any Fifth syntax, what is a knowledge graph in practical terms?
], [
A knowledge graph is a set of statements about things and their relationships. In RDF, each statement is a triple that can be connected to other triples, forming a graph.
])

#Frame([
What are the three parts of an RDF triple, and what role does each part play?
], [
A triple has *subject*, *predicate*, and *object*. The subject is the thing we describe, the predicate is the relationship, and the object is the value or related thing.
])

#Frame([
Why do RDF graphs use IRIs for resources instead of plain strings like "flour"?
], [
IRIs provide globally stable identity. Strings are just text values, but IRIs let data from different systems refer to the same entity without naming collisions.
])

#Frame([
What is the difference between a resource node and a literal in RDF?
], [
Resources are identified by IRIs and can appear in many relationships. Literals are data values like strings, numbers, or dates, and are typically used as objects.
])

#Frame([
How do prefixes or namespace aliases make RDF readable without losing global identity?
], [
A prefix maps short names to full IRIs. For example, `k:Flour` can stand for `http://example.com/kitchen#Flour`, keeping graphs readable while preserving unique identifiers.
])

#Frame([
How is RDF commonly written in text files before we discuss programming language embeddings?
], [
A common syntax is Turtle. It represents the same triple model with compact notation and prefixes.
```
@prefix k: <http://example.com/kitchen#> .
k:Flour k:isIn k:Pantry .
k:Flour k:grams 500 .
```
])

#Frame([
How should we think about SPARQL when coming from SQL or list-processing backgrounds?
], [
Think in *graph patterns*. You describe what must be true in connected triples, leaving variables for unknown parts, and the engine binds matching values.
])

#Frame([
What is a triple store, and why does it matter beyond local examples?
], [
A triple store persists RDF data and exposes standard query/update interfaces. It allows multiple applications to share and query graph knowledge consistently.
])

#Frame([
What are named graphs, and when are they especially useful?
], [
Named graphs give subgraphs their own IRI identity. They help with provenance, versioning, bulk retrieval, access control, and metadata about data sources.
])

#Frame([
What does RDFS add on top of raw RDF triples?
], [
RDFS adds modeling vocabulary such as classes, properties, `rdfs:subClassOf`, `rdfs:subPropertyOf`, `rdfs:domain`, and `rdfs:range`.
])

#Frame([
What does "semantics" mean here, and why do developers care about entailment?
], [
Semantics means rules can derive new facts from existing facts. With entailment, your answers can become richer over time as you add schema knowledge.
])

#Frame([
Can you show a tiny entailment idea without diving into formal rule sets?
], [
If `k:Player rdfs:subClassOf k:Person` and `k:Alice rdf:type k:Player`, then we can infer `k:Alice rdf:type k:Person`.
])

#Frame([
Now that the conceptual model is clear, what Fifth features map directly to this world?
], [
Fifth provides built-in `triple`, `graph`, `store`, and `query` constructs so you can encode these RDF concepts directly in programs.
])

