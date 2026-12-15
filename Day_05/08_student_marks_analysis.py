students = {
    "A": 85,
    "B": 90,
    "C": 76,
    "D": 95,
    "E": 82
}

for student, marks in students.items():
    total_marks = marks
    percentage = (total_marks / 100) * 100
    highest_marks = max(students.values())
    lowest_marks = min(students.values())

print("Total Marks:", sum(students.values()))
print("Average Marks:", sum(students.values()) / len(students))
print("Highest Marks:", max(students.values()))
print("Lowest Marks:", min(students.values()))