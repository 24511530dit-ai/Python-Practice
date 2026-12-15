def check_even_odd(num):
    if num % 2 == 0:
        return "even"
    else:
        return "odd" 
    
print("Enter a number: ")
number = int(input())
result = check_even_odd(number)
print(f"The number {number} is {result}.")

