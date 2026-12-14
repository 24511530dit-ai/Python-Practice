num = int(input("Enter a number: "))
reverse = 0
while num > 0:
    digit = num % 10
    num = num // 10
    reverse = reverse * 10 + digit
print("Reverse of the number is:", reverse)