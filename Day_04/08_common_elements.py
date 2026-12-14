list1 = [2, 4, 7, 5, 3]
list2 = [4, 8, 3, 1, 9]

common_numbers = []

for num in list1:
    if num in list2:
        common_numbers.append(num)
print("Common numbers:", common_numbers)




