A = [1, 2, 3, 4, 5]
B = [4, 5, 6, 7, 8]

set_A = set(A)
set_B = set(B)

unique_elements = set_A.symmetric_difference(set_B)
print(unique_elements)