#pagebreak()

= 4 · Functions, Overloading, and Guards

#v(1.2em)

#import "shared.typ": Frame

#Frame([
What is a function in Fifth, and why is it central to building larger programs?
], [
A name, parameters, a return type *after* the parameter list, and a body.
])

#Frame([
What is the smallest complete function that still demonstrates Fifth syntax clearly?
], [
```
add_one(i: int): int {
  return i + 1;
}
```
])

#Frame([
How does overloading let one concept have multiple implementations?
], [
Multiple functions with same name but different parameter types/arity or *guards*.
])

#Frame([
What is a guard, and how is it different from putting an `if` inside a function body?
], [
A guard is a boolean constraint attached to a parameter pattern. It decides *which overload is selected* before entering the body.
])

#Frame([
Can we see two overloads where a guard chooses the right behavior by input range?
], [
```
scale_amount(g: int | g > 1000): float { return g / 1000.0; }
scale_amount(g: int): float { return 0.0; }
```
])

#Frame([
Why do guards make APIs easier to reason about as a codebase grows?
], [
To express *preconditions* declaratively and pick the right implementation.
])

#Frame([
How should we think about function signatures when modeling kitchen knowledge?
], [
Treat signatures as contracts. Names describe intent, types describe shape, and guards describe valid domains. This keeps data-cleaning and graph-building functions explicit.
])

#Frame([
What is a practical rule of thumb for deciding between one function with `if` and multiple guarded overloads?
], [
Use one function when behavior differences are small and local. Use overloads with guards when each case has distinct semantics or preconditions.
])

