import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Temporarily hardcode (শুধু test এর জন্য)
  await Supabase.initialize(
    url: 'https://vibnzowrrjloozyonzhd.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZpYm56b3dycmpsb296eW9uemhkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA0OTA5OTUsImV4cCI6MjA5NjA2Njk5NX0.Xkd-BdXO9CIzEBnOkH85-7dIqykwAgklenafq2w_2Eg',
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const ProviderScope(
      child: DecovistaApp(),
    ),
  );
}