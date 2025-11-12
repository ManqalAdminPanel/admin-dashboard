import 'package:admin_dashboard/dashboard.dart';
import 'package:flutter/material.dart';
import "package:supabase_flutter/supabase_flutter.dart";

final String key="";
final String urlKey="";

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: urlKey,
    anonKey:key ,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manqal Döner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Roboto"
      ),
      home: AdminPanel()
    );
  }
}


