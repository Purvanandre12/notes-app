import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key, required this.onNewNoteCreated});

final Function(Note) onNewNoteCreated; //home_screen pe jo onNewNoteCreated function tha woh (uska object i.e Note) create_note me call karenge so that ui pe dikhega whatever user had written in their note
  
  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("New Note")),
        backgroundColor:  const Color.fromARGB(107, 3, 168, 244),
        
      ),

      body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              style: const TextStyle(fontSize: 28),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Title"
              ),
            ),
            const SizedBox(height:10),
            TextFormField(
              controller: bodyController,
              style: const TextStyle(fontSize: 18),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "Your Story"
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          if(titleController.text.isEmpty){
            return;
          }
          if(bodyController.text.isEmpty){
            return;
        }
        final note = Note(         //object of a new note
         body: bodyController.text,
         title:titleController.text,

        );
        widget.onNewNoteCreated(note);
        Navigator.of(context).pop();   ///In Flutter, Navigator.of(context).pop(); is a command used to close the current screen (route) and return to the previous one in the application's navigation stack. 

        },
        child :Icon(Icons.save),
        ));
   
  }
}