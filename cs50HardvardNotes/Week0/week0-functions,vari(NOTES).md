# Lecture 0

- When typing into terminal **"code [name].py"** create a file to start coding where you would need to save it
- **"python [name].py"** is a command terminal line for running that python file that you had saved previously. 
- TIP: make sure to save before running
- To make comments use a Hashtag (#) before the line -- It can serve as a to do list and organise
- To do a multi line comment you use 3 """ and another """ at the end. And anything between would be commented.
## Variables

- Variable is just a container for some value
- "name = input("What's your name?")" -- Name is the variable
- "**print(name)**" -- Prints the variable that was enterd by the user
- This can also be called a **'return value'**
- "**print("Hello, " + name)**" -- The plus can be used to add multiple strings
- "**print("Hello, ",name)**" - adding commas allows multiple arguments

- **String(Str)** = A sequence of text (data type)

- **print(*objects, sep=' ', end='\n\', file=sys.stdout, flush=False)**  --- official documnetation for the Print function
- **name = input("What's your name?")**
  Print("Hello, ", end="")
  Print(name)  
  "The end argument ends every line, if the above code runs it will print the name next to Hello, [name] because its ending all code on that line."
  "The sep='' stands for seperator, and adds what you want to seperate each argument and it could just be a space."
- **Parameter** = is a function that asks you to fill in for example 'name' in the above examples.
- **Argument** = is the actual value you put into the blank for example print("Hello"), the "hello" is the argument.

- **print(f"hello, {name}")** - This is called a F-String, the f stands for "formatted" and its piece of text with an f in front, where anything inside { } is replaced with its value.
- **name = name.strip()** -- removes white space from Str, when people accidentally hit spacebar too much and just over overall clean the aesthetics.
- **name = name.capitalize()** - Capitalises the users input only the first letter
- **name = name.title()** - Capitalizes the first letter of each word.
- **name = name.strip().title()** - chain functions together
-name = input("What's your name?").strip().title() - putting the code on 1 line making things cleaner
- You can add as many functions as much as you want but it would be messy.
------------------------------------------------
- Int (Data Type)
- + - * / %
- x = input("What is x?")
  y = input("What is y?")
  z = x + y
  print(z)
  [The line of code above will not give you the correct number, the reason being is that it is picking up the enter numbers as a STR which would simply combine the number not ADD]
- There are ways to solve this by converting the inputs to INT
    - x = input("What is x?")
      y = input("What is y?")
      z = int(x) + int(y)
      print(z)
      ---------------------------
      x = int(input("What is x?"))
      y = int(input("What is y?"))
      print(x + y)

-------------------------------------------------

- Float [A number that has a decimal point]
      - x = float(input("What is x?"))
        y = float(input("What is y?"))
        print(x + y)
- round(number [, ndigits]) -- ndigits is # of digits
- We can add commas to numbers like 10000
      - x = float(input("What is x?"))
        y = float(input("What is y?"))
        z = round(x + y)
        print(f"{z:,}")
- With round to the nearest decimal point you can use round function for example:
      - x = float(input("What is x?"))
        y = float(input("What is y?"))
        z = round(x / y, 2)
        print(z)
- OR you can use a F-String:
      - x = float(input("What is x?"))
        y = float(input("What is y?"))
        z = (x / y)
        print(f"{z:.2f}")
      ^ This rounds it to the closest decimal
--------------------------------------------------
**fUNCTIONS** 

- def [define, used at the start of creating a new function]
- When creating a function, all code that you want used in the function needs to all be indented [pressed TAB] so that python knows what is in the function:
      - def hello(to):
            print("Hello", to)
    
        name = input("What is your name? ")
        hello(name)
-First 2 lines of the code we are defining our own function but it has been designed to take a parameter as an input and were using the value of the parameter to plug into print
- This function can also be used in another way:
      - def hello(to = "World"):
          print("Hello", to)

        hello()
        name = input("What is your name? ")
        hello(name)
      - This line of code shows that when there are no parameters being call within the function it will default with to = "world" resulting with Hello, World. Whereas when you add a parameter you will get a different result
- def main():
    name = input("What is your name? ")
    hello(name)

  def hello(to = "World"):
    print("Hello", to)

  main()
This code helps organises functions where we can add it at the top.

- return [just returns a value]
-For example:
      - def main():
          x = int(input("What is x? "))
          print("x squared is ",square(x))

         def square(n):
           return n * n

        main()
      