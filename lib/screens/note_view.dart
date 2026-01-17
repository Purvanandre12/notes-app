import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';

class NoteView extends StatelessWidget {
  const NoteView({super.key, required this.note, required this.index, required this.onNewNoteDeleted});

final Note note;
final int index;

final Function(int) onNewNoteDeleted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Note View"),
        actions: [
          IconButton(onPressed:(){
          showDialog(
            context: context, 
            builder: (context){
              return AlertDialog(
                title: Text("Delete this Note?"),
                content:Text("Note ${note.title} will be deleted!"),

                actions: [
                  TextButton
                  (onPressed: (){
                    Navigator.of(context).pop();
                    onNewNoteDeleted(index);
                    Navigator.of(context).pop();
                  },
                  child: Text("DELETE"),
                  ),
                  TextButton
                  (onPressed: (){
                    Navigator.of(context).pop();
                  },
                  child: Text("CANCEL"),
                  ),
                ],
              );
            });
          }, 
          icon: Icon(Icons.delete))
        ],
      ),

      body:Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title,
              style: TextStyle(fontSize: 26),
            ),
            const SizedBox(height: 10.0),
            Text(
              note.body,
              style: TextStyle(fontSize: 18),
            )
          ],
        ),)
    );
  }
}