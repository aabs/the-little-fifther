#pagebreak()

= 2 · Values and Expressions

#v(1.2em)

#import "shared.typ": Frame

#Frame([
What is the smallest useful unit of meaning in a Fifth program?
], [
A value. Fifth starts with familiar scalar types like `int`, `long`, `float`, `double`, `bool`, and `string`.
])

#Frame([
How do we give a value a name so we can reuse it in later expressions?
], [
Use a typed binding: `a: int = 5;`. You can also declare then assign later: `a: int; a = 5;`.
])

#Frame([
How are text values represented, and why do they matter in our kitchen examples?
], [
The `string` type holds immutable text. Strings appear as ingredient names, labels, and literal objects in RDF facts.
```
name: string = "flour";
```
])

#Frame([
Which arithmetic operators does Fifth provide for numeric computation?
], [
`+ - * / ** %`  with usual precedence. Division promotes as needed.
])

#Frame([
How do we compare values when deciding between two branches of behavior?
], [
Comparison operators `==`, `!=`, `<`, `<=`, `>`, `>=` compare two values and produce a `bool`. They are the backbone of every conditional:
```
enough: bool = flourGrams >= 500;
```
])

#Frame([
How do boolean operators let us combine multiple conditions into one decision?
], [
`&&` (and), `||` (or), `~` (xor), and unary `!` (not) combine `bool` values. Compound conditions keep branching explicit:
```
canBake: bool = hasFlour && hasSugar;
```
])

#Frame([
How are statements separated, and what role does whitespace play?
], [
Inside blocks use `;`. Whitespace is friendly where unambiguous.
])

#Frame([
How do we annotate code so future readers understand intent without changing behavior?
], [
`//` starts a line comment that the compiler ignores. Good comments explain *why* code is structured the way it is, capturing domain decisions and edge cases that the code alone cannot express.
])

#Frame([
Can we write a complete numeric binding that will be reused in later chapters?
], [
```
flourGrams: int = 500;
```
])

#Frame([
Can we pair that numeric value with a string label for display and graph facts?
], [
```
item: string = "flour";
```
])

#Frame([
What does expression evaluation buy us before we even introduce functions?
], [
It lets us build derived values directly from existing names:
```
total: int = flourGrams + 200;
enough: bool = total >= 600;
```
])

#Frame([
Why spend so much time on values before talking about graphs and queries?
], [
Because graph code is still code. If variable binding, operators, and boolean reasoning are clear, the knowledge-graph features become easier instead of mysterious.
])

