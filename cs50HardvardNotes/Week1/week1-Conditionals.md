# Week 1 - Conditionals

**Conditionals**
- Conditionals allow your program to make decisions, choosing one thing or another depending on the specified conditions.
    - **Operators**:
        - ``` < ```   ```>``` greater than or less than
        - >=
        - <=
        - ==
        - !=
---
**IF statements**
- if statements use Bool (Boolean) values (true or false) to decide whether or not to execute code.
- For example: 
```sql
x = int(input("Whats x? "))
y = int(input("Whats y? "))

if x < y:
    print("x is less than y")

```
---
**Control Flow, elif and else**

```sql
x = int(input("What's x? "))
y = int(input("What's y? "))

if x < y:
    print("x is less than y")
if x > y:
    print("x is greater than y")
if x == y:
    print("x is equal to y")
```
- Here in this code we have used the if statements over and over again BUT this can be improved apon where code can run more smoother and the control flow is easier to read.
- For example using 'elif' statements:
```sql
x = int(input("What's x? "))
y = int(input("What's y? "))

if x < y:
    print("x is less than y")
elif x > y:
    print("x is greater than y")
elif x == y:
    print("x is equal to y")
```
- this allow the program to make fewer decisions BUT this can also be improved further
- For example, using 'else' : 
```sql
x = int(input("What's x? "))
y = int(input("What's y? "))

if x < y:
    print("x is less than y")
elif x > y:
    print("x is greater than y")
else:
    print("x is equal to y")
```
---
**OR statement**
- ```or``` allows your program to decide between one or more alternatives
- For example:
```sql
x = int(input("What's x? "))
y = int(input("What's y? "))

if x < y or x > y:
    print("x is not equal to y")
else:
    print("x is equal to y")
```
---
AND

- similiar to OR, AND can be used within conditional statements
- For example:
```sql
score = int(input("Score: "))

if score >= 90 and score <= 100:
    print("Grade: A")
elif score >=80 and score < 90:
    print("Grade: B")
elif score >=70 and score < 80:
    print("Grade: C")
elif score >=60 and score < 70:
    print("Grade: D")
else:
    print("Grade: F")
```

---
**Modulo (%)**
- In maths, parity refers to whether a number is even or odd
- modulo (%) is an operator that gives you the remainder after dividing, and that remainder is 0 if it divides evenly.

```sql
x = int(input("What's x? "))

if x % 2 == 0:
    print("Even")
else:
    print("Odd")
```

---
**Create our own parity function**
- We can create our own fucntion to check whether or not a number is odd or even:
```sql
def main():
    x = int(input("What's x? "))
    if is_even(x):
        print("Even")
    else:
        print("Odd")


def is_even(n):
    if n % 2 == 0:
        return True
    else:
        return False


main()
```
- what this code is doing is calculating the remainder and uses the remainder of a number to determine whether it is odd or even based on the calculations.

---
Pythonic

```sql
def main():
    x = int(input("What's x? "))
    if is_even(x):
        print("Even")
    else:
        print("Odd")


def is_even(n):
    return True if n % 2 == 0 else False


main()
```

```sql
def main():
    x = int(input("What's x? "))
    if is_even(x):
        print("Even")
    else:
        print("Odd")


def is_even(n):
    return n % 2 == 0


main()
```

---
Match

- Similar to if, elif, and else statements, match statements can be used to conditionally run code that matches certain values.
- Consider the following program:
```sql
name = input("What's your name? ")

if name == "Harry":
      print("Gryffindor")
elif name == "Hermione":
      print("Gryffindor")
elif name == "Ron": 
      print("Gryffindor")
elif name == "Draco":
      print("Slytherin")
else:
      print("Who?")
```

- This can be improved with ```or```:
```sql
name = input("What's your name? ")

  if name == "Harry" or name == "Hermione" or name == "Ron": 
      print("Gryffindor")
  elif name == "Draco":
      print("Slytherin")
  else:
      print("Who?")
```

- Alternatively we can use "MATCH" statements to map names to house:
```sql
 name = input("What's your name? ")

  match name: 
      case "Harry":
          print("Gryffindor")
      case "Hermione":
          print("Gryffindor")
      case "Ron": 
          print("Gryffindor")
      case "Draco":
          print("Slytherin")
      case _:
          print("Who?")
```
- NOTICE: the use of the underscore _ in the last case, it is a similiar behaviour as ELSE.
- BUT we can further improve this code:
```sql
name = input("What's your name? ")

  match name: 
      case "Harry" | "Hermione" | "Ron":
          print("Gryffindor")
      case "Draco":
          print("Slytherin")
      case _:
          print("Who?")
```



