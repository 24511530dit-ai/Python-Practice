def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

def multiply(a, b):
    return a * b    

def divide(a, b):
    if b == 0:
        return "Error: Division by zero is not allowed."
    return a / b

a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
operation = input("Enter the operation (+, -, *, /): ")
result = None
if operation == '+':
    result = add(a, b)
elif operation == '-':
    result = subtract(a, b)
elif operation == '*':
    result = multiply(a, b)
elif operation == '/':
    result = divide(a, b)

print(f"The result of the operation is: {result}")
