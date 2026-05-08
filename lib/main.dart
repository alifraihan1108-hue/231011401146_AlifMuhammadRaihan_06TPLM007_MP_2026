import 'package:flutter/material.dart';

void main() {
  runApp(const WorkshopApp());
}

class WorkshopApp extends StatelessWidget {
  const WorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  // Data dummy workshop
  final List<Map<String, String>> daftarWorkshop = const [
    {
      'judul': 'Workshop Flutter & Dart Dasar',
      'tanggal': 'Senin, 12 Mei 2026',
      'lokasi': 'Lab Komputer A, Gedung F Lt. 2',
      'kuota': '25 / 30 Peserta',
    },
    {
      'judul': 'Workshop UI/UX Design Mobile',
      'tanggal': 'Rabu, 14 Mei 2026',
      'lokasi': 'Aula Serbaguna, Gedung B Lt. 1',
      'kuota': '10 / 40 Peserta',
    },
    {
      'judul': 'Workshop Machine Learning Python',
      'tanggal': 'Jumat, 16 Mei 2026',
      'lokasi': 'Lab Komputer B, Gedung F Lt. 3',
      'kuota': '30 / 30 Peserta',
    },
    {
      'judul': 'Workshop Web Development React',
      'tanggal': 'Sabtu, 17 Mei 2026',
      'lokasi': 'Ruang Seminar 02, Gedung C Lt. 4',
      'kuota': '5 / 35 Peserta',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: const Text(
          'Workshop Kampus',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 4,
        shadowColor: Colors.black38,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: const Color(0xFF1976D2).withOpacity(0.1),
            child: Text(
              '${daftarWorkshop.length} Workshop Tersedia',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1565C0),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          // ListView daftar workshop
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarWorkshop.length,
              itemBuilder: (context, index) {
                final workshop = daftarWorkshop[index];
                return KartuWorkshop(
                  judul: workshop['judul']!,
                  tanggal: workshop['tanggal']!,
                  lokasi: workshop['lokasi']!,
                  kuota: workshop['kuota']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Widget Kartu Workshop ────────────────────────────────────────────────────

class KartuWorkshop extends StatelessWidget {
  final String judul;
  final String tanggal;
  final String lokasi;
  final String kuota;

  const KartuWorkshop({
    super.key,
    required this.judul,
    required this.tanggal,
    required this.lokasi,
    required this.kuota,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Judul Workshop (Visual Hierarchy 1) ──
            Text(
              judul,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D1B4B),
              ),
            ),

            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFE0E0E0)),
            const SizedBox(height: 12),

            // ── Tanggal (Visual Hierarchy 2) ──
            Row(
              children: [
                const Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: Color(0xFF1565C0),
                ),
                const SizedBox(width: 8),
                Text(
                  tanggal,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF424242),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ── Lokasi (Visual Hierarchy 2) ──
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  size: 18,
                  color: Color(0xFF1565C0),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    lokasi,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF424242),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ── Kuota ──
            Row(
              children: [
                const Icon(
                  Icons.people,
                  size: 18,
                  color: Color(0xFF1565C0),
                ),
                const SizedBox(width: 8),
                Text(
                  'Kuota: $kuota',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF424242),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ── Tombol Daftar (ElevatedButton) ──
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Berhasil mendaftar: $judul'),
                      backgroundColor: const Color(0xFF1565C0),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                child: const Text(
                  'Daftar',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}