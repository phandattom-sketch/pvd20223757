import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool soundOn = true;
  bool autoSave = true;
  double volume = 0.2;
  int highScore = 3500;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cấu hình game đố vui"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Âm thanh"),
                Row(
                  children: [
                    Checkbox(
                      value: soundOn,
                      onChanged: (v) => setState(() => soundOn = v!),
                    ),
                    const Text("Bật")
                  ],
                )
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Điểm cao nhất"),
                Text("$highScore"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tự động lưu game"),
                Row(
                  children: [
                    Checkbox(
                      value: autoSave,
                      onChanged: (v) => setState(() => autoSave = v!),
                    ),
                    const Text("Bật")
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            const Text("Volume"),
            Slider(
              value: volume,
              min: 0,
              max: 1,
              onChanged: (v) => setState(() => volume = v),
            )
          ],
        ),
      ),
    );
  }
}
