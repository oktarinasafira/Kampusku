import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';

class FormTugasScreen extends StatefulWidget {
  final MataKuliah mk;

  const FormTugasScreen({super.key, required this.mk});

  @override
  State<FormTugasScreen> createState() => _FormTugasScreenState();
}

class _FormTugasScreenState extends State<FormTugasScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController judulController = TextEditingController();

  final TextEditingController deskripsiController = TextEditingController();

  bool _adaPerubahan = false;
  bool _izinkanKeluar = false;

  static const Color navy = Color(0xFF06152B);
  static const Color cardColor = Color(0xFF071629);

  void _tandaiPerubahan(String value) {
    if (!_adaPerubahan && value.isNotEmpty) {
      setState(() {
        _adaPerubahan = true;
      });
    }
  }

  Future<void> _konfirmasiKeluar() async {
    if (!_adaPerubahan) return;

    final hasil = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: navy,
          title: const Text(
            'Batalkan perubahan?',
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            'Data tugas yang sudah kamu isi akan hilang '
            'jika keluar tanpa menyimpan.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Tidak'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Ya, Keluar',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );

    if (hasil == true && mounted) {
      setState(() {
        _izinkanKeluar = true;
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.pop(context);
        }
      });
    }
  }

  void simpanTugas() {
    if (_formKey.currentState!.validate()) {
      final hasil = {
        'judul': judulController.text.trim(),
        'deskripsi': deskripsiController.text.trim(),
      };

      setState(() {
        _izinkanKeluar = true;
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.pop(context, hasil);
        }
      });
    }
  }

  @override
  void dispose() {
    judulController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_adaPerubahan || _izinkanKeluar,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && !_izinkanKeluar) {
          _konfirmasiKeluar();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,

        appBar: AppBar(
          title: const Text('Tambah Tugas'),
          backgroundColor: navy,
          foregroundColor: Colors.white,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tambah Tugas Baru',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Mata Kuliah: ${widget.mk.nama}',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Judul Tugas',
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: judulController,
                  onChanged: _tandaiPerubahan,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Masukkan judul tugas',
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul tugas harus diisi';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Deskripsi Tugas',
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: deskripsiController,
                  onChanged: _tandaiPerubahan,
                  maxLines: 4,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Masukkan deskripsi tugas',
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: simpanTugas,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10427D),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Simpan Tugas'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
