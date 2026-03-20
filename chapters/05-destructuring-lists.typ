#pagebreak()

= 5 · Destructuring and Lists

#v(1.2em)

#import "shared.typ": Frame

#Frame(26, [
Why destructure?
], [
To bind the *inside* of a value directly in the parameter list or pattern.
])

#Frame(27, [
A pantry item?
], [
```
scale(( { name, grams }): Item, factor: float): Item {
  return { name: name, grams: grams * factor };
}
```
])

#Frame(28, [
Lists?
], [
`xs: int [] = [1, 2, 3];`
])

#Frame(29, [
Comprehensions?
], [
```
xs: int[] = [1,2,3];
doubles: int[] = [x * 2 for x in xs];
```
])

#Frame(30, [
Filter while mapping?
], [
```
heavy: string[] = [i for i in ["flour", "sugar", "salt"] if grams(i) > 100];
```
])

