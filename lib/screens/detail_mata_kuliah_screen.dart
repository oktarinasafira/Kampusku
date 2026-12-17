import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';
import '../app_routes.dart';

class DetailMataKuliahScreen extends StatefulWidget {
  final MataKuliah mk;

  const DetailMataKuliahScreen({super.key, required this.mk});

  @override
  State<DetailMataKuliahScreen> createState() => _DetailMataKuliahScreenState();
}

class _DetailMataKuliahScreenState extends State<DetailMataKuliahScreen> {
  static const Color navy = Color(0xFF06152B);
  static const Color navyLight = Color(0xFF0A2345);
  static const Color cardColor = Color(0xFF071629);
  static const Color blueIcon = Color(0xFF10427D);

  final List<Map<String, String>> _tugas = [];

  Future<void> _tambahTugas() async {
    final hasil = await Navigator.pushNamed<Map<String, String>>(
      context,
      AppRoutes.formTugas,
      arguments: widget.mk,
    );

    if (!mounted || hasil == null) return;

    setState(() {
      _tugas.add(hasil);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Tugas "${hasil['judul']}" berhasil ditambahkan')),
    );
  }

  void _lihatDetailTugas(Map<String, String> tugas) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailTugasScreen(
          judul: tugas['judul'] ?? '',
          deskripsi: tugas['deskripsi'] ?? '',
        ),
      ),
    );
  }

  Widget _detailTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: blueIcon,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.mk;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Detail Mata Kuliah',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 10),

          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [navyLight, cardColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: navyLight),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                size: 55,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Center(
            child: Text(
              mk.nama,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 8),

          Center(
            child: Text(
              mk.kode,
              style: const TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ),

          const SizedBox(height: 28),

          const Row(
            children: [
              SizedBox(
                width: 6,
                height: 28,
                child: ColoredBox(color: Color(0xFF2196F3)),
              ),
              SizedBox(width: 12),
              Text(
                'Informasi Perkuliahan',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: navyLight),
            ),
            child: Column(
              children: [
                _detailTile(
                  icon: Icons.school_outlined,
                  title: 'Jumlah SKS',
                  value: '${mk.sks} SKS',
                ),
                const Divider(color: Color(0xFF193451), height: 1),
                _detailTile(
                  icon: Icons.calendar_month_outlined,
                  title: 'Hari',
                  value: mk.hari,
                ),
                const Divider(color: Color(0xFF193451), height: 1),
                _detailTile(
                  icon: Icons.access_time,
                  title: 'Jam Kuliah',
                  value: mk.jam,
                ),
                const Divider(color: Color(0xFF193451), height: 1),
                _detailTile(
                  icon: Icons.room_outlined,
                  title: 'Ruangan',
                  value: mk.ruang,
                ),
                const Divider(color: Color(0xFF193451), height: 1),
                _detailTile(
                  icon: Icons.person_outline,
                  title: 'Dosen',
                  value: mk.dosen,
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Daftar Tugas',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 10),

          if (_tugas.isEmpty)
            const Text(
              'Belum ada tugas untuk mata kuliah ini.',
              style: TextStyle(color: Colors.white70),
            ),

          for (final tugas in _tugas)
            Card(
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: navyLight),
              ),
              child: ListTile(
                leading: const Icon(
                  Icons.assignment_outlined,
                  color: Colors.white,
                ),
                title: Text(
                  tugas['judul'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: const Text(
                  'Ketuk untuk melihat detail tugas',
                  style: TextStyle(color: Colors.white60),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white),
                onTap: () => _lihatDetailTugas(tugas),
              ),
            ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

// HALAMAN DETAIL TUGAS

class DetailTugasScreen extends StatelessWidget {
  final String judul;
  final String deskripsi;

  const DetailTugasScreen({
    super.key,
    required this.judul,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        backgroundColor: const Color(0xFF06152B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.assignment, size: 55, color: Colors.blue),

            const SizedBox(height: 20),

            const Text(
              'Judul Tugas',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 8),

            Text(
              judul,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Deskripsi Tugas',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF071629),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0A2345)),
              ),
              child: Text(
                deskripsi.isEmpty ? 'Tidak ada deskripsi tugas.' : deskripsi,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
