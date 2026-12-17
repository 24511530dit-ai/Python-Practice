try:
    num = int(input("Enter a number: "))
    square = num * num
    print(square)
except ValueError:
    print("Invalid error")
