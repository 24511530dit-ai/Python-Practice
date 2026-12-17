class Employee:

    def __init__(self, name, emp_id, salary):
        self.name = name
        self.emp_id = emp_id
        self.salary = salary

    def display(self):
        print("Employee name:", self.name)
        print("Employee.emp_id:", self.emp_id)
        print("Employee.salary:", self.salary)

employee1 = Employee("Siya", 876, 30000)
employee2 = Employee("Riya", 654, 50000)

employee1.display()
employee2.display()

