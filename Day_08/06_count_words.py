file = open("notes.txt", "r")

content = file.read()

words = content.split()

total_words = len(words)

print("Total number of words:", total_words)

file.close()
