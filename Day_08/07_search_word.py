file = open("notes.txt", "r")

content = file.read()

word = input("Enter a word to search: ")

if word.lower() in content.lower():
    print("Word found in the file")
else:
    print("Word not found in the file")

file.close()