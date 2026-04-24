import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// Reproductor global para usarlo en todos los botones
final AudioPlayer player = AudioPlayer();

// Función para reproducir el sonido según el número
void playSound(int soundNumber) {
  player.play(
    AssetSource('note$soundNumber.wav'),
  );
}
// void playSound(int soundNumber) async {
//   final player = AudioPlayer();
//   await player.play(AssetSource('note$soundNumber.wav'));
// }

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: false,
      ),
      title: 'Material App',
      home: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildTextButton(Colors.purple, 1),
            buildTextButton(Colors.indigo, 2),
            buildTextButton(Colors.blue, 3),
            buildTextButton(Colors.green, 4),
            buildTextButton(Colors.yellow, 5),
            buildTextButton(Colors.orange, 6),
            buildTextButton(Colors.red, 7)
          ],
        ),
      ),
    );
  }

  // Ahora el botón recibe también el número de sonido
  Widget buildTextButton(Color color, int soundNumber) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
        ),
        onPressed: () {
          playSound(soundNumber);
        },
        child: const Text(""),
      ),
    );
  }
}