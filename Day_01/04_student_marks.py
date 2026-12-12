english = int(input("Enter your English marks: "))
maths = int(input("Enter your Maths marks: "))
science = int(input("Enter your Science marks: "))
history = int(input("Enter your History marks: "))
ai = int(input("Enter your AI marks: "))

total = english + maths + science + history + ai
print("Total marks obtained:", total)

average = total / 5
print("Average marks:", average)

percentage = (total / 500) * 100
print("Percentage:", percentage)

