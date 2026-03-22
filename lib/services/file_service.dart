import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/note.dart';

class FileService {
  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File("${dir.path}/notes.json");
  }

  Future<List<Note>> loadNotes() async {
    try {
      final file = await _getFile();

      if (!await file.exists()) return [];

      String content = await file.readAsString();
      List jsonData = jsonDecode(content);

      return jsonData.map((e) => Note.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future saveNotes(List<Note> notes) async {
    final file = await _getFile();

    String data = jsonEncode(notes.map((note) => note.toJson()).toList());

    await file.writeAsString(data);
  }
}
