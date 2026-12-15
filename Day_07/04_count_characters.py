text = (input("Enter the text: "))
print("The length of the text is:", len(text))

spaces = 0
for char in text:
    if char == " ":
        spaces = spaces + 1
print("The number of spaces in the text is:", spaces)

vowels = 0
for char in text:
    if char.lower() in "aeiou":
        vowels = vowels + 1
print("The number of vowels in the text is:", vowels)


