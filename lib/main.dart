import 'package:flutter/material.dart';
import 'package:notes_for_me/note_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: "https://dvwipuhldyjxhlekoqtl.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImR2d2lwdWhsZHlqeGhsZWtvcXRsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQzNzExMzEsImV4cCI6MjA2OTk0NzEzMX0.W9e038aAxo5aP0-o0uz9k8vmAzpEbQv2Jzp8HDMbVOY"
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


@override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:NotePage(),
    );
  }
}