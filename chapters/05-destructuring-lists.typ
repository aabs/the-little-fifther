#pagebreak()

= 5 · Destructuring and Lists

#v(1.2em)

#import "shared.typ": Frame

#Frame([
Why is destructuring valuable when working with structured data like recipe items?
], [
Destructuring pulls the *inner fields* of a structured value directly into scope without writing accessor calls everywhere. Instead of `item.Name` and `item.Grams` on every line, the pattern unpacks both in the function signature.
])

#Frame([
What does destructuring look like in a real function that transforms an item?
], [
```
scale(( { name, grams }): Item, factor: float): Item {
  return { name: name, grams: grams * factor };
}
```
])

#Frame([
How are homogeneous sequences represented when we need to process many values?
], [
Arrays are declared with `[]` appended to the element type, and initialised with `[ ]` literals. They let us collect related values — ingredient amounts, names, or steps — for uniform processing:
```
grams: float[] = [500.0, 200.0, 50.0];
```
])

#Frame([
How do list comprehensions express mapping in a compact, readable form?
], [
```
xs: int[] = [1,2,3];
doubles: int[] = [x * 2 for x in xs];
```
])

#Frame([
Can a comprehension both filter and project values in one pass?
], [
```
heavy: string[] = [i for i in ["flour", "sugar", "salt"] if grams(i) > 100];
```
])

#Frame([
What mental model helps when reading complex destructuring patterns?
], [
Read from outer shape to inner fields: first identify the container type, then each field binding. Treat the pattern as a map of where data is extracted.
])

#Frame([
Why are lists and comprehensions especially useful before we query graph stores?
], [
They train the same thinking: iterate over collections, filter by conditions, and project only needed values. That mirrors how query results are consumed.
])

#Frame([
How can we keep comprehension code understandable as logic grows?
], [
Keep each comprehension focused on one transformation goal. If conditions or projections become dense, split them into named helper functions.
])

