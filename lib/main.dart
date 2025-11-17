import 'package:flutter/material.dart';
import 'package:olam/app/app.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://tbvojpvodrxtafyeacta.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRidm9qcHZvZHJ4dGFmeWVhY3RhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MjUxNzgwMjQsImV4cCI6MjA0MDc1NDAyNH0.SrREduYtfgcxYWRYDgD_n7jHotOprzsBLt4PUllhjEI',
  );

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;
