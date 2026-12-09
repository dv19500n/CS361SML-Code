# CS361SML-Code
## Functions and Data Types
### Basic Values, Arithmetic and Recursion
- Double | real -> real | Multiplies a real number by 2.0
- Min | real * real -> real | Takes two real values and returns the smaller real value
- Factorial | int -> int | Computes n! recursively
- Max | int * int *int -> int | Takes three integers and returns the larger integer
- Gcd | int * int -> int | Takes two integers and computes the greatest common divisor using  subtraction.
- Fib | int -> int | Computes Fibonacci numbers recursively.
- Sum | int -> int | Computes the sum of integers from 1 to x.
### Tuples and List Operations
- Concat | ∀ ''a . ''a list * ''a list → ''a list | Takes two lists and combines them recursively
- Length | ∀ ''a . ''a list → int | Takes a list and returns the length of the list recursively
- DoubleAll | int list → int list | Doubles all the elements in list of integers
- Reverse | ∀ ''a . ''a list → ''a list | Reverses a list
- Filter_even | int list → int list | Filters a list keeping only the even integers
- Sum_list | int list → int | Sums up all the integers in a list
### Pattern Matching and Higher-Order Functions
- Reverse2 | ∀ 'a . 'a list → 'a list | Takes in a list an reverses the the elements in the list
- Fact2 | int → int | Takes in a numbers and returns the factorial of the number
- Apply2 | ∀ ''a 'b . (''a → 'b) * ''a list → 'b list | Takes in a function and a list and applies the function to the list
- Square2 | int → int | Takes a number and returns the square of the number 
- Exp | int * int → int | Takes in two variables. The first variable is the base and the second variable is the exponent
- F and Map | int → int | Takes in a list and if the number is a 0 it turns the number into a 1 otherwise it turns the number into a 5
- Length2 | ∀ 'a . 'a list → int | Takes in a list and returns the length of the list
- Concat2 | ∀ 'a . 'a list * 'a list → 'a list | Takes in two list and combines them
- Sum | int list → int | Takes in a list and returns the sum of all the numbers
### 'Nat' Arithmetic
- Plus | Nat → Nat → Nat | Takes in two Nat variables and adds them
- Times | Nat → Nat → Nat | Takes in two Nat variables and multiplies them 
- Natint | Nat → int | Takes in a Nat variable and returns it as an integer
- Intnat | int → Nat | Takes in an integer and returns it as a Nat variable

### Binary Trees
- Lookup | int BinaryTree * int → bool | Takes in a BinaryTree and returns false if tree is empty otherwise it returns true
- Inorder | ∀ 'a . 'a BinaryTree → 'a list | Takes in a BinaryTree and returns the list inorder
- Preorder | ∀ 'a . 'a BinaryTree → 'a list | Takes in a BinaryTree and returns the list preorder
- Postorder |∀ 'a . 'a BinaryTree → 'a list | Takes in a BinaryTree and returns the list postorder
