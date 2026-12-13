age = int(input("Enter your age: "))
python = input("Do you know Python? (yes/no): ").strip().lower()
project = input("Have you completed any projects? (yes/no): ").strip().lower()
if age >= 18 and python == "yes" and project == "yes":
    print("You are eligible for the program.")
else:
    print("You are not eligible for the program.")