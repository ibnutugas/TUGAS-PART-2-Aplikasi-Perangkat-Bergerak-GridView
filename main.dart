import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas GridView',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        useMaterial3: true,
      ),
      home: const TugasChecklistPage(),
    );
  }
}

class Tugas {
  String namaTugas;
  bool statusSelesai;

  Tugas({required this.namaTugas, this.statusSelesai = false});
}

class TugasChecklistPage extends StatefulWidget {
  const TugasChecklistPage({super.key});

  @override
  State<TugasChecklistPage> createState() => _TugasChecklistPageState();
}

class _TugasChecklistPageState extends State<TugasChecklistPage> {
  List<Tugas> daftarTugas = [
    Tugas(namaTugas: 'Bikin UI login project Laravel'),
    Tugas(namaTugas: 'Tugas Besar'),
    Tugas(namaTugas: 'Latihan'),
    Tugas(namaTugas: 'Daily check'),
    Tugas(namaTugas: 'Mengerjakan laporan'),
    Tugas(namaTugas: 'Belajar GridView Flutter'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                'Check Keseharianmu. Jangan sampai lupa ya!',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
            ),
            Text(
                'MyCheckAppz',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.normal)
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
            alignment: Alignment.centerLeft,
            child: const Text(
              'To-Do List Hari Ini (Grid Mode)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A237E),
              ),
            ),
          ),
          Expanded(
            // Di sini ListView diganti menjadi GridView.builder
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: daftarTugas.length,
              // gridDelegate ini yang ngatur seberapa banyak kotak ke samping
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Artinya ada 2 kolom / 2 kotak ke samping
                crossAxisSpacing: 12, // Jarak horizontal antar kotak
                mainAxisSpacing: 12, // Jarak vertikal antar kotak
                childAspectRatio: 1.2, // Mengatur bentuk kotak (lebar berbanding tinggi)
              ),
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  // Isi di dalam kotak Grid
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        daftarTugas[index].namaTugas,
                        maxLines: 3, // Maksimal 3 baris biar teks nggak keluar kotak
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w500,
                          color: daftarTugas[index].statusSelesai ? Colors.grey : Colors.black87,
                          decoration: daftarTugas[index].statusSelesai
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Checkbox(
                          value: daftarTugas[index].statusSelesai,
                          activeColor: const Color(0xFF1A237E),
                          onChanged: (bool? nilaiBaru) {
                            setState(() {
                              daftarTugas[index].statusSelesai = nilaiBaru ?? false;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}