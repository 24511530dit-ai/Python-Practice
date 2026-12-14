numbers = [1, 2, 3, 2, 4, 1, 5]

unique_numbers = []

for number in numbers:
    if number not in unique_numbers:
        unique_numbers.append(number)
print(unique_numbers)

print("Original list:", numbers)
print("Unique list:", unique_numbers)