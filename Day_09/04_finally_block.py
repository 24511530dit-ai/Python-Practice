try:
    num = int(input("Enter a number: "))
    square = num * num
    print(square)
except ValueError:
    print("Please enter a valid number")
finally:
    print("Program completed")