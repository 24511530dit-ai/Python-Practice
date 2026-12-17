class Calculator:
    def add(self, a, b):
        print("Addition:", a + b)

    def subtract(self, a, b):
        print("Subtraction:", a - b)

    def multiply(self, a, b):
        print("Multiply:", a * b)

calc = Calculator()

num1 = int(input("Enter first number: "))
num2 = int(input("Enter second number: "))

calc.add(num1, num2)
calc.subtract(num1, num2)
calc.multiply(num1, num2)
