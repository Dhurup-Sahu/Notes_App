
import 'package:flutter/material.dart';
import 'package:notes_app/database/notes_database.dart';
import 'package:notes_app/screens/notes_dialog.dart';
import 'package:notes_app/screens/notes_card.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {

  List<Map<String, dynamic>> notes = [];

  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    final fetchNotes = await NotesDatabase.instance.getNotes();

    setState(() {
      notes = fetchNotes;
    });

  }

  List<Color> noteColors = [
    const Color(0xFFF3E5F5), // Light Purple
    const Color(0xFFFFF3E0), // Light Orange
    const Color(0xFFE1F5FE), // Light Blue
    const Color(0xFFFCE4EC), // Light Pink
    const Color(0xFF89CFF0), // Baby Blue
    const Color(0xFFFFABAB), // Light Red
    const Color(0xFFB2F9FC), // Light Cyan
    const Color(0xFFFF059A), // Light Peach
    const Color(0xFFFFE485), // Moccasin
    const Color(0xFF98FB98), // Pale Green
    const Color(0xFFFF0788), // Gold
    const Color(0xFFAFEEEE), // Pale Turquoise
    const Color(0xFFFFB6C1), // Light Pink
    const Color(0xFFFAFAD2), // Light Goldenrod Yellow
    const Color(0xFF030303), // Light Grey
  ];

  void showNoteDialog({int? id, String? title, String? content, int colorIndex = 0}){
    showDialog(
        context: context,
        builder: (dialogContext){
          return NotesDialog(
            colorIndex: colorIndex,
            noteColors: noteColors,
            noteId: id,
            content: content,
            title: title,
            onNoteSaved: (newTitle, newDescription, selectedColorIndex, currentDate) async {
              if(id == null) {
                await NotesDatabase.instance.addNote(newTitle, newDescription, currentDate, selectedColorIndex);
              } else {
                await NotesDatabase.instance.updateNote(newTitle, newDescription, currentDate, selectedColorIndex, id);
              }
              fetchNotes();
            },
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Notes',
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          showNoteDialog();
        },
        backgroundColor: Colors.white,
        child: Icon(Icons.add, color: Colors.black87,),
      ),
      body: notes.isEmpty
      ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notes_outlined,
              size: 80,
              color: Colors.grey[600],
            ),
            SizedBox(height: 20),
            Text('No Notes Found',
              style: TextStyle(
                fontSize: 20,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            )
          ],
        ),
      )
          : Padding(padding: EdgeInsets.all(16),
        child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.85,
            ),
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];

              return NoteCard(
                note: note,
                  onDelete: () async {
                    await NotesDatabase.instance.deleteNote(note['id']);
                    fetchNotes();
                  },
                onTap: (){
                  showNoteDialog(
                      id: note['id'],
                      title: note['title'],
                      content: note['description'],
                      colorIndex: note['color']
                  );
                },
                noteColors: noteColors
              );

            }
        ),

      )
      ,
    );
  }
}
