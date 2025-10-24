import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorBMI());
}

class KalkulatorBMI extends StatelessWidget {
  const KalkulatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const TampilanKalkulator(),
    );
  }
}

class TampilanKalkulator extends StatefulWidget {
  const TampilanKalkulator({super.key});

  @override
  State<TampilanKalkulator> createState() => _TampilanKalkulatorState();
}

class _TampilanKalkulatorState extends State<TampilanKalkulator> {
  final _bbcontroller = TextEditingController();
  final _tbcontroller = TextEditingController();

  double? hasil;
  String komentar = "Masukkan nilai";
  String jenisKelamin = "Laki-laki";

  void hitung() {
    final double berat = double.tryParse(_bbcontroller.text) ?? 0;
    final double tinggiInCm = double.tryParse(_tbcontroller.text) ?? 0;

    setState(() {
      if (berat > 0 && tinggiInCm > 0) {
        final double tinggiInM = tinggiInCm / 100;
        final double bmi = berat / (tinggiInM * tinggiInM);
        hasil = bmi;

        // Pisahkan hasil berdasarkan jenis kelamin
        if (jenisKelamin == "Laki-laki") {
          if (bmi < 18.5) {
            komentar = "Berat badan kurang, bro!";
          } else if (bmi < 25) {
            komentar = "Mantap bro! Badan ideal";
          } else if (bmi < 30) {
            komentar = "Sedikit berisi, jaga pola makan ya!";
          } else {
            komentar = "Obesitas, ayo mulai olahraga!";
          }
        } else {
          if (bmi < 18.5) {
            komentar = "Kamu terlalu kurus, sis";
          } else if (bmi < 25) {
            komentar = "Keren banget, tubuh ideal";
          } else if (bmi < 30) {
            komentar = "Agak berisi nih, sis";
          } else {
            komentar = "Wah, sudah melebihi standar";
          }
        }
      } else {
        hasil = null;
        komentar = "Masukkan data yang valid!";
      }
    });
  }

  void reset() {
    setState(() {
      _bbcontroller.clear();
      _tbcontroller.clear();
      hasil = null;
      komentar = "Masukkan nilai";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      appBar: AppBar(
        title: const Text("Kalkulator BMI"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "Hitung Indeks Massa Tubuh (BMI)",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Pilihan jenis kelamin
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Jenis Kelamin: "),
                DropdownButton<String>(
                  value: jenisKelamin,
                  items: const [
                    DropdownMenuItem(
                        value: "Laki-laki", child: Text("Laki-laki")),
                    DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      jenisKelamin = value!;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // TextField berat badan
            TextField(
              controller: _bbcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Berat Badan (kg)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // TextField tinggi badan
            TextField(
              controller: _tbcontroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Tinggi Badan (cm)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol hitung dan reset
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: hitung,
                  icon: const Icon(Icons.calculate),
                  label: const Text("Hitung BMI"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 15),
                OutlinedButton.icon(
                  onPressed: reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.teal),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Hasil perhitungan
            Card(
              color: Colors.white,
              elevation: 5,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text(
                      "Hasil Perhitungan",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      hasil != null
                          ? hasil!.toStringAsFixed(1)
                          : "--",
                      style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      komentar,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Card media sosial
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Card(
                    color: Colors.teal[100],
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: const [
                          Icon(Icons.facebook, color: Colors.blue, size: 40),
                          SizedBox(height: 8),
                          Text("Hitung BMI Mu"),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Card(
                    color: Colors.teal[100],
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: const [
                          Icon(Icons.camera_alt, color: Colors.purple, size: 40),
                          SizedBox(height: 8),
                          Text("@kalkulatorbmi_id"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
