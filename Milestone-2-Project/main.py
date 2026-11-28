import mysql.connector
from fastapi import FastAPI
from pydantic import BaseModel
app=FastAPI()
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Password",
    database="Notes"
)
cursor=connection.cursor()
print("Connected Successfully!")
notes={
    "id":1,
    "title":"something",
    "content":"something"
}

@app.get("/notes")
def view_notes():
    cursor.execute("SELECT * FROM Notes")
    notes=cursor.fetchall()
    notes_list=[]
    for note in notes:
      notes_dict={
        "id":note[0],
        "title":note[1],
        "content":note[2]
      }
      notes_list.append(notes_dict)
    return notes_list
@app.get("/notes/{id}")
def view_note(id):
  sql="""SELECT * FROM Notes WHERE id=%s"""
  value=(id,)
  cursor.execute(sql,value)
  note=cursor.fetchone()
  note_dict={
     "id":note[0],
      "title":note[1],
      "content":note[2]
  }
  return note_dict

class Note(BaseModel):
   title:str
   content:str
@app.post("/notes")
def write_note(note:Note):
   sql="""INSERT INTO Notes (title,content)
   VAlUES(%s,%s)"""
   values=(note.title,note.content)
   cursor.execute(sql,values)
   connection.commit()
   return {
    "message": "Note created successfully",
    "title": note.title,
    "content": note.content
    }
@app.put("/notes/{id}")
def update_note(id,note:Note):
   sql="""UPDATE Notes SET title=%s,content=%s
   WHERE id=%s"""
   values=(note.title,note.content,id)
   cursor.execute(sql,values)
   connection.commit()
   return {
       "message": "Note updated successfully",
       "title": note.title,
       "content": note.content
       }
@app.delete("/notes/{id}")
def delete_note(id):
   sql="""DELETE FROM Notes WHERE id=%s
   """
   values=(id,)
   cursor.execute(sql,values)
   connection.commit()
   return{
      "message":"Note deleted successfully!"
   }