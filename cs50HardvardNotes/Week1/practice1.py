def main():
    mark = int(input("What is your grade? "))
    grade(mark)
    if is_even(mark):
        print("Even")
    else:
        print("Odd")


def grade(score):
    if score >= 90:
        print("You got an A")
    elif score > 80:
        print("You got a B")
    elif score >= 70:
        print("You got a C")
    elif score >= 60:
        print("You got a D")
    else:
        print("You have failed")


def is_even(number):
     if number % 2 == 0:
        return True
     else:
        return False


main()
