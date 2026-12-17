try:
    num1 = 10
    num2 = 0
    divide = num1 / num2
except ZeroDivisionError:
    print("Cannot divide by zero")
except ValueError:
    print("Please enter a valid number")

