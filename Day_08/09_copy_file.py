file1 = open("source.txt", "w")

file1.write("Python is easy to learn.\n")
file1.write("File handling is an important concept.")

file1.close()

file1 = open("source.txt", "r")

content = file1.read()

file1.close()

file2 = open("destination.txt", "w")

file2.write(content)

file2.close()

print("Content copied successfully")

file2 = open("destination.txt", "r")

print(file2.read())

file2.close()