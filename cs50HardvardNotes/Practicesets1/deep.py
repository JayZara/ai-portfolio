def main():
    user = input("Enter a number or a number in word? ").strip().lower()
    if user == "42" or user == "forty two" or user == "forty-two":
        print("Yes")
    else:
        print("No")
        



main()