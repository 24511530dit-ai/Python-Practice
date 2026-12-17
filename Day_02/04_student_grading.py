percentage = float(input("Enter your percentage: "))
if percentage >= 90:
    print("Grade: A")
elif percentage >= 75 and percentage < 90:
    print("Grade: B")
elif percentage >= 60 and percentage < 75:
    print("Grade: C")
elif percentage >= 40 and percentage < 60:
    print("Grade: D")
else:
    print("Grade: F")

if percentage < 0 or percentage > 100:
    print("Invalid percentage. Please enter a value between 0 and 100.")  