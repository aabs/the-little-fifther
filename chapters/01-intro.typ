#pagebreak()

= 1 · Beginnings

#v(1.2em)

#import "shared.typ": Frame

#Frame([
What kind of language is Fifth, and why should a beginner care?
], [
A general-purpose, strongly typed language on .NET with first-class *knowledge graph* features. You can write normal programs and model knowledge in the same language.
])

#Frame([
What problem is Fifth trying to solve that other languages often leave awkward?
], [
In many ecosystems, RDF and SPARQL feel bolted on through libraries. Fifth makes *triples, graphs, stores, and queries* native so data reasoning can live directly in your core code.
])

#Frame([
Who is this book for, and what prior experience is enough to follow along?
], [
Anyone comfortable with variables, functions, and conditionals can start here. If you have graph or semantic web experience, great; if not, each frame introduces the idea before using it.
])

#Frame([
What does Fifth syntax look like when you first read it?
], [
The basic syntax feels familiar to C-style languages: typed variables, braces, and explicit returns. Then it adds special syntax for *guards*, *destructuring*, *graph literals*, and *query literals*.
])

#Frame([
How should you read a "Little" book so the ideas actually stick?
], [
Read the left side as a concept prompt, then the right side as a working answer with code. Pause often, rewrite snippets, and mentally predict outputs before reading ahead.
])

#Frame([
What recurring example domain will we use to connect programming ideas to graph ideas?
], [
We use a kitchen theme: ingredients, pantry locations, and recipes. It keeps examples concrete while we move from scalar values to triples and queries.
])

#Frame([
What will you be able to do by the end of this book?
], [
Build small Fifth programs, model recipe knowledge as triples, persist graphs to a store, and answer practical questions with embedded SPARQL queries.
])

