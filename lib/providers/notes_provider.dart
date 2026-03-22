import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/file_service.dart';
import 'dart:math';

class NotesProvider extends ChangeNotifier {
  final FileService _fileService = FileService();

  List<Note> _notes = [];

  List<Note> get notes {
    _notes.sort((a, b) {
      if (a.isPinned && !b.isPinned) return -1;
      if (!a.isPinned && b.isPinned) return 1;
      return 0;
    });
    return _notes;
  }

  Future loadNotes() async {
    _notes = await _fileService.loadNotes();
    notifyListeners();
  }

  void addNote(String title, String content) {
    _notes.add(
      Note(
        id: Random().nextDouble().toString(),
        title: title,
        content: content,
      ),
    );

    _fileService.saveNotes(_notes);
    notifyListeners();
  }

  void updateNote(String id, String title, String content) {
    final note = _notes.firstWhere((n) => n.id == id);

    note.title = title;
    note.content = content;

    _fileService.saveNotes(_notes);
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);

    _fileService.saveNotes(_notes);
    notifyListeners();
  }

  void togglePin(String id) {
    final note = _notes.firstWhere((n) => n.id == id);
    note.isPinned = !note.isPinned;

    _fileService.saveNotes(_notes);
    notifyListeners();
  }
}
