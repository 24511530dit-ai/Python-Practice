numbers = [1, 2, 2, 3, 3, 3, 4, 4, 4, 4]
unique_numbers = set(numbers)
frequency = {}
for num in unique_numbers:
    frequency[num] = numbers.count(num)
print(frequency)