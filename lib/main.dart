import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: MyAppStateFul()),
    );
  }
}

class MyAppStateFul extends StatefulWidget {
  const MyAppStateFul({super.key});

  @override
  State<MyAppStateFul> createState() => _MyAppStateFulState();
}

class _MyAppStateFulState extends State<MyAppStateFul> {
  // final duration = await player.setUrl("");

  Future<void> play(String number) async {
    final player = AudioPlayer();
    await player.play(UrlSource('assets/assets_note$number.wav'));
  }

  Expanded buildKey(String numberOfSound, Color color) {
    return Expanded(
      child: TextButton(
        onPressed: () => {play(numberOfSound)},
        style: TextButton.styleFrom(padding: EdgeInsets.all(0)),
        child: Container(
          width: 1000,
          height: 100,
          color: color,
          child: Text(""),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 0.0,
      children: [
        buildKey("1", Colors.red),
        buildKey("2", Colors.orange),
        buildKey("3", Colors.yellow),
        buildKey("4", Colors.teal),
        buildKey("5", Colors.green),
        buildKey("6", Colors.blue),
        buildKey("7", Colors.purple),
      ],
    );
  }
}
