#pagebreak()

= 4 · Functions, Overloading, and Guards

#v(1.2em)

#import "shared.typ": Frame

#Frame(20, [
What’s a function?
], [
A name, parameters, a return type *after* the parameter list, and a body.
])

#Frame(21, [
How does it look?
], [
```
add_one(i: int): int {
  return i + 1;
}
```
])

#Frame(22, [
Overloading?
], [
Multiple functions with same name but different parameter types/arity or *guards*.
])

#Frame(23, [
What is a guard?
], [
A boolean constraint that must hold for that overload to match.
])

#Frame(24, [
Example with a guard?
], [
```
scale_amount(g: int | g > 1000): float { return g / 1000.0; }
scale_amount(g: int): float { return 0.0; }
```
])

#Frame(25, [
Why guards?
], [
To express *preconditions* declaratively and pick the right implementation.
])

