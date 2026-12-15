sentence = input("Enter a sentence: ")

vowels = 0
for char in sentence:
    if char.lower() in "aeiou":
        vowels = vowels + 1

consonants = 0
for char in sentence:
    if char.isalpha() and char.lower() not in "aeiou":
        consonants = consonants + 1

print("The number of vowels in the sentence is:", vowels)
print("The number of consonants in the sentence is:", consonants)
