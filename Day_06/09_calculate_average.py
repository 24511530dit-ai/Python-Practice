def calculate_average(a, b, c):
    total = a + b + c
    average = total / 3
    return average
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
c = int(input("Enter third number: "))
result = calculate_average(a, b, c)
print(f"The average of the three numbers is: {result}")