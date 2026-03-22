import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';
import '../screens/edit_note_screen.dart';

class NoteTile extends StatelessWidget {
  final Note note;

  const NoteTile({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NotesProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(note.title),

        subtitle: Text(
          note.content,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        leading: IconButton(
          icon: Icon(note.isPinned ? Icons.push_pin : Icons.push_pin_outlined),
          onPressed: () {
            provider.togglePin(note.id);
          },
        ),

        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            provider.deleteNote(note.id);
          },
        ),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)),
          );
        },
      ),
    );
  }
}
