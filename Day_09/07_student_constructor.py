class Student:
    def __init__(self, name, age, branch):
        self.name = name
        self.age = age
        self.branch = branch

    def display(self):
        print("Student name:", self.name)
        print("Student age:", self.age)
        print("Student branch:", self.branch)

student1 = Student("Siya", 20, "AI")
student2 = Student("Riya", 21, "AI")

student1.display()
student2.display()

                 