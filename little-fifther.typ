
#set page(width: 6.125in, height: 9.25in, margin: 0.6in)
#set text(font: "Palatino Linotype", size: 9pt)
#set par(justify: false, leading: 1.2em)

#let title = "The Little Fifth-er"
#let subtitle = "A Little Book about Fifth and Knowledge Graphs in Your Kitchen"

// Title page
= #title
#subtitle

_
This little book uses small, numbered frames.
Each frame shows a short *Question* and a short *Answer*,
like in *The Little Schemer* — but about the *Fifth* language and knowledge graphs.
_

=== How to read this book
- Read the *left column* first.
- Peek at the *right column* when you want the next step.
- Try the tiny code snippets.
- Keep turning pages.

// Include chapters
#include "chapters/01-intro.typ"
#include "chapters/02-values-expr.typ"
#include "chapters/03-control-flow.typ"
#include "chapters/04-functions-guards.typ"
#include "chapters/05-destructuring-lists.typ"
#include "chapters/06-classes-namespaces.typ"
#include "chapters/07-kg-basics.typ"
#include "chapters/08-triples-graphs.typ"
#include "chapters/09-queries-trig-stores.typ"
#include "chapters/10-exceptions-projects.typ"
#include "chapters/11-recipes-capstone.typ"
