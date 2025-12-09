import 'package:ffmpeg_pigeon_mre/messages.g.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: FutureBuilder(
            future: MreApi().sum(3, 4),
            builder: (context, asyncSnapshot) {
              if (asyncSnapshot.hasData) {
                return Text('Sum is: ${asyncSnapshot.data}');
              } else if (asyncSnapshot.hasError) {
                return Text('Error: ${asyncSnapshot.error}');
              } else {
                return const CircularProgressIndicator();
              }
            },
          ),
        ),
      ),
    );
  }
}
