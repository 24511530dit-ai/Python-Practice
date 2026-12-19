import json
students = []

def add_student():
    try:
        roll_no = int(input("Enter roll number: "))
        age = int(input("Enter age: "))
        marks = float(input("Enter marks: "))

        if age <= 0:
            print("Age must be greater than zero!")
            return

        if marks < 0 or marks > 100:
            print("Marks must be between 0 and 100!")
            return

    except ValueError:
        print("Invalid input! Please enter numbers correctly.")
        return

    for student in students:
        if student["roll_no"] == roll_no:
            print("Roll number already exists!")
            return

    name = input("Enter student name: ")
    branch = input("Enter branch: ")

    student = {
        "roll_no": roll_no,
        "name": name,
        "age": age,
        "branch": branch,
        "marks": marks
    }

    students.append(student)
    print("Student added successfully!")

def view_students():

    if len(students) == 0:
        print("No students found.")

    else:
        for student in students:
            print("-------------------------")
            print("Roll Number:", student["roll_no"])
            print("Name:", student["name"])
            print("Age:", student["age"])
            print("Branch:", student["branch"])
            print("Marks:", student["marks"])

def search_student():
    search_roll = int(input("Enter roll number to search: "))

    found = False

    for student in students:
        if student["roll_no"] == search_roll:
            print("Student found!")
            print("Name:", student["name"])
            print("Age:", student["age"])
            print("Branch:", student["branch"])
            print("Marks:", student["marks"])
            found = True

    if found == False:
        print("Student not found.")

def update_student():
    try:
        search_roll = int(input("Enter roll number to update: "))
    except ValueError:
        print("Invalid roll number!")
        return

    found = False

    for student in students:
        if student["roll_no"] == search_roll:
            print("Student found! Enter new details.")

            new_name = input("Enter new name: ")
            new_branch = input("Enter new branch: ")

            try:
                new_age = int(input("Enter new age: "))
                new_marks = float(input("Enter new marks: "))

                if new_age <= 0:
                    print("Age must be greater than zero!")
                    return

                if new_marks < 0 or new_marks > 100:
                    print("Marks must be between 0 and 100!")
                    return

            except ValueError:
                print("Invalid input! Age and marks must be numbers.")
                return

            student["name"] = new_name
            student["branch"] = new_branch
            student["age"] = new_age
            student["marks"] = new_marks

            print("Student details updated successfully!")
            found = True
            break

    if not found:
        print("Student not found.")

def save_students():
    with open("students.json", "w") as file:
        json.dump(students, file, indent=4)

    print("Student data saved successfully!")

def load_students():
    global students

    try:
        with open("students.json", "r") as file:
            students = json.load(file)

        print("Student data loaded successfully!")

    except FileNotFoundError:
        print("No saved student data found.")

def main_menu():
    while True:
        print("\n========== MAIN MENU ==========")
        print("1. Add Student")
        print("2. View Students")
        print("3. Search Student")
        print("4. Update Student")
        print("5. Delete Student")
        print("6. Save Students")
        print("7. Exit")
        
        choice = input("Enter your choice: ")

        if choice == "1":
            add_student()

        elif choice == "2":
            view_students()

        elif choice == "3":
            search_student()

        elif choice == "4":
            update_student()

        elif choice == "5":
            delete_student()

        elif choice == "6":
            save_students()

        elif choice == "7":
            save_students()
            print("Exiting Student Management System...")
            break

        else:
            print("Invalid choice! Please try again.")

load_students()
main_menu()

