import 'package:notes_for_me/note.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NoteDatabase {
  final database = Supabase.instance.client.from('notes');  

  Future createNote(Note newNote) async{
    await database.insert(newNote.toMap());
  }

  Future updateNote(Note oldNote, String newContent) async {
    await database.update({'content': newContent}).eq('id', oldNote.id!);
  }

  Future deleteNote(Note note) async {
    await database.delete().eq('id', note.id!);
  }


    final stream = Supabase.instance.client
      .from('notes')
      .stream(primaryKey: ['id'])
      .map((maps) => maps.map((map) => Note.fromMap(map)).toList());
}

