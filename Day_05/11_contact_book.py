contacts = {
    "Amit": "9876543210",
    "Riya": "9876543211",
    "Rahul": "9876543212"
}

print(contacts)

contacts["Sneha"] = "9876543213"
print(contacts)

contacts["Amit"] = "9876543214"
print(contacts)

print(f"Riya's contact number is: {contacts['Riya']}")

contacts.pop("Rahul")
print(contacts)

