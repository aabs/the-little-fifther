#pagebreak()

= 8 · Triples and Graph Operations

#v(1.2em)

#import "shared.typ": Frame

#Frame(41, [
Add a triple?
], [
`g += <"sugar", "grams", 200>;`
])

#Frame(42, [
Combine graphs?
], [
`kitchen: graph = g + @< <"salt", "grams", 50>; >;`
])

#Frame(43, [
Save to a store?
], [
`myStore += kitchen;`  // Transparent persistence.
])

#Frame(44, [
Remove or difference?
], [
Use graph operators as supported by the runtime; keep facts tidy.
])

