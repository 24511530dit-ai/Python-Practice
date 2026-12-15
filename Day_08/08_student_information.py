file = open("student_info.txt", "w")

file.write("Name: Siya\n")
file.write("Age: 21\n")
file.write("Branch: AI&DS\n")
file.write("Semester: 6\n")

file.close()

file = open("student_info.txt", "r")

content = file.read()

print(content)

file.close()