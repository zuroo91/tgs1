import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {

  static Future init() async {

    await Supabase.initialize(
      url: "https://chhejavqwieefezykbmo.supabase.co",
      anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNoaGVqYXZxd2llZWZlenlrYm1vIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMyNTY5ODIsImV4cCI6MjA4ODgzMjk4Mn0.o6dGCNVQWa-5LR8VqU96Z1uymgj_mt-kKkJowV0VC8g",
    );

  }

  static final client = Supabase.instance.client;

}