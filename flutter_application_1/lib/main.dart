import 'package:flutter/material.dart';

void main() {
  runApp(const Modul6App());
}

class Modul6App extends StatelessWidget {
  const Modul6App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 6 - Interaction & User Input',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Untuk TextField (Latihan 1)
  String _nama = "";

  // Untuk DropdownButton (Latihan 2)
  String _selectedOption = "Pilihan 1";
  final List<String> _options = ["Pilihan 1", "Pilihan 2", "Pilihan 3"];

  // Untuk gabungan (Latihan 3)
  double _sliderValue = 50;
  bool _switchValue = false;
  String _umur = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Modul 6 - Interaction & Input")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================== LATIHAN 1 ==================
            const Text("1. TextField Input", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(
                labelText: "Masukkan Nama",
                border: OutlineInputBorder(),
              ),
              onChanged: (text) {
                setState(() {
                  _nama = text;
                });
              },
            ),
            const SizedBox(height: 10),
            Text("Halo, $_nama", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const Divider(height: 30, thickness: 2),

            // ================== LATIHAN 2 ==================
            const Text("2. Dropdown Pilihan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: _selectedOption,
              items: _options.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedOption = newValue!;
                });
              },
            ),
            const SizedBox(height: 10),
            Text("Pilihan Anda: $_selectedOption", style: const TextStyle(fontSize: 16)),
            const Divider(height: 30, thickness: 2),

            // ================== LATIHAN 3 ==================
            const Text("3. Gabungan Input", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(
                labelText: "Masukkan Umur",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (text) {
                setState(() {
                  _umur = text;
                });
              },
            ),
            const SizedBox(height: 20),
            Text("Nilai Slider: ${_sliderValue.toStringAsFixed(0)}"),
            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              divisions: 100,
              label: _sliderValue.toStringAsFixed(0),
              onChanged: (newValue) {
                setState(() {
                  _sliderValue = newValue;
                });
              },
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Aktifkan Switch:"),
                Switch(
                  value: _switchValue,
                  onChanged: (newValue) {
                    setState(() {
                      _switchValue = newValue;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String hasil = "Umur: $_umur, Slider: ${_sliderValue.toStringAsFixed(0)}, Switch: $_switchValue";
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(hasil)),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
