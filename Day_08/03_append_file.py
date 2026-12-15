file = open("notes.txt", "a")

file.write("Python supports different file modes.\n")
file.write("We can read and write files using Python.\n")

file.close()

file = open("notes.txt", "r")

content = file.read()

print(content)

file.close()