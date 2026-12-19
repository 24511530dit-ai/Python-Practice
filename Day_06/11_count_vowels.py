def count_vowels(text):
    vowels = "aeiouAEIOU"
    count = 0
    for char in text:
        if char in vowels:
            count = count + 1
    return count

text = input("Enter a string: ")
vowel_count = count_vowels(text)
print(f"The number of vowels in the string is: {vowel_count}") 