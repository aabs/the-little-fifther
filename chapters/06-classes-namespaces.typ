#pagebreak()

= 6 · Classes and Namespaces

#v(1.2em)

#import "shared.typ": Frame

#Frame(31, [
Do we have classes?
], [
Yes—properties and methods in braces.
])

#Frame(32, [
A class for ingredients?
], [
```
class Item {
  Name: string;
  Grams: float;
}
```
])

#Frame(33, [
Construct one?
], [
```
flour: Item = new Item { Name = "flour", Grams = 500.0 };
```
])

#Frame(34, [
Namespaces?
], [
Import with aliasing to shorten IRIs when doing RDF work.
])

#Frame(35, [
Example alias?
], [
```
alias x as <http://example.com/kitchen#>;
```
])

