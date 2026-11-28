import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Password",
    database="college"
)

print("Connected Successfully!")

cursor = connection.cursor()

# First Query
cursor.execute("SELECT * FROM students")
rows = cursor.fetchall()

print("All Students:")
for row in rows:
    print(row)

print("---------------------")
sql="""
INSERT INTO students
VALUES (%s,%s,%s,%s)
"""
values=(5,"Rakesh",19,105)
cursor.execute(sql,values)
connection.commit()
print("Student inserted succefully")
cursor.execute("SELECT * FROM students")
rows = cursor.fetchall()

print("All Students:")
for row in rows:
    print(row)
sql="""
UPDATE students
SET age =%s
WHERE student_id=%s
"""
values=(21,5)
cursor.execute(sql,values)
connection.commit()
print("student updated")
cursor.execute("SELECT * FROM students")
rows = cursor.fetchall()

print("All Students:")
for row in rows:
    print(row)

connection.close()