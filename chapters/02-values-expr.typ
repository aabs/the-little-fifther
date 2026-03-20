#pagebreak()

= 2 · Values and Expressions

#v(1.2em)

#import "shared.typ": Frame

#Frame(6, [
What is the simplest thing?
], [
A value: `int`, `long`, `float`, `double`, `bool`, `string`.
])

#Frame(7, [
How do we bind a value?
], [
`a: int = 5;`  or declare first then assign: `a: int; a = 5;`.
])

#Frame(8, [
Strings?
], [
`name: string = "flour";`  // Our kitchen theme begins.
])

#Frame(9, [
Arithmetic?
], [
`+ - * / ** %`  with usual precedence. Division promotes as needed.
])

#Frame(10, [
Comparison?
], [
`== != < <= > >=`  produce `bool`.
])

#Frame(11, [
Logic?
], [
`&& || ~` (xor) and unary `!`.
])

#Frame(12, [
Statements end?
], [
Inside blocks use `;`. Whitespace is friendly where unambiguous.
])

#Frame(13, [
Comments?
], [
Use `//` for line comments.
])

#Frame(14, [
A tiny pantry number?
], [
```
flourGrams: int = 500;
```
])

#Frame(15, [
And a name we can print?
], [
```
item: string = "flour";
```
])

