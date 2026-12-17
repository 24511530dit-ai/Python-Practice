class Person:
    def display_name(self, name):
        print("Name:", name)

class Student(Person):
    pass

student1 = Student()

student1.display_name("Siya")