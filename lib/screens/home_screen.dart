import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/screens/create_note.dart';
import 'package:notes_app/screens/widgets/note_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

List<Note> notes =List.empty(growable: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Center(child: Text("Flutter Notes")),
        backgroundColor: const Color.fromARGB(107, 3, 168, 244),

      ),
      body : ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index){
          return NoteCard(
            note: notes[index], 
            index:index,
            onNewNoteDeleted: onNewNoteDeleted);
        }),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context)=>CreateNote(onNewNoteCreated: onNewNoteCreated,))); 

        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.lightBlue,
),
  );
  }
  void onNewNoteCreated(Note note){
    notes.add(note);
    setState(() {
      
    });


  }
  void onNewNoteDeleted(int index){
    notes.removeAt(index);
    setState(() {
      
    });

  }
}