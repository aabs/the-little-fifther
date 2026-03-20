#pagebreak()

= 3 · Control Flow

#v(1.2em)

#import "shared.typ": Frame

#Frame([
How does a Fifth program choose between two different paths at runtime?
], [
With `if/else` blocks. The condition goes in parentheses, and each branch is wrapped in braces. The `else` clause is optional but good practice when a fallback action matters.
])

#Frame([
What does a realistic branch look like in the kitchen domain?
], [
```
if (flourGrams > 0) {
  print("We can bake.");
} else {
  print("Buy flour.");
}
```
])

#Frame([
How do we repeat work while a condition remains true?
], [
A `while` loop re-evaluates its condition before each iteration and exits as soon as that condition is `false`. The pattern needs an initialiser before the loop and state that advances toward termination inside it:
```
while (bags > 0) { ... }
```
])

#Frame([
What actually causes a `while` loop to stop, and why is that important?
], [
The loop stops when its condition becomes `false`. Good loop design means each iteration moves state toward that point.
])

#Frame([
Can we model inventory consumption with a loop that clearly terminates?
], [
```
bags: int = 3;
while (bags > 0) {
  print("Use one bag.");
  bags = bags - 1;
}
```
])

#Frame([
How can conditionals and loops work together in one coherent flow?
], [
Use `if/else` inside loops to branch per item, or use a loop inside one branch to process a subset of data. Control flow composes from small pieces.
])

#Frame([
Why master control flow before learning Fifth-specific graph features?
], [
Queries and graph updates still depend on standard program decisions: when to run, when to retry, and when to stop. Strong control flow keeps graph logic predictable.
])

