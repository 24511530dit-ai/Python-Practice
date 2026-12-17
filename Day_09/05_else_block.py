try:
    num = int(input("Enter a number: "))

except ValueError:
    print("Invalid input! Please enter an integer.")

else:
    if num % 2 == 0:
        print("The number is even.")
    else:
        print("The number is odd.")
