import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:kampusku/data/dummy_jadwal.dart';
import 'package:kampusku/widgets/kartu_mata_kuliah.dart';

import '../app_routes.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  static const Color navy = Color(0xFF06152B);
  static const Color navyLight = Color(0xFF0A2345);
  static const Color cardColor = Color(0xFF071629);
  static const Color blueIcon = Color(0xFF10427D);

  @override
  Widget build(BuildContext context) {
    final tanggal = DateFormat(
      'EEEE, d MMMM y',
      'id_ID',
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 56,
        title: const Text(
          'KampusKu',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.all(7),
          child: Image.asset(
            'assets/images/logo_utb.jpeg',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.school, color: Colors.white),
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;
          final lebarKonten = lebar.clamp(320.0, 1100.0);

          final duaKolom = lebar >= 700;

          final lebarKartu = duaKolom
              ? (lebarKonten - 52) / 2
              : lebarKonten - 36;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Center(
              child: SizedBox(
                width: lebarKonten,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selamat Datang Oktarina Safira!',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      tanggal,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Banner pengumuman
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [navyLight, cardColor],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: navyLight),
                      ),
                      child: const Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: blueIcon,
                            child: Icon(
                              Icons.campaign,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pengumuman',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Jangan lupa periksa jadwal kuliah '
                                  'dan informasi akademik terbaru.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Judul jadwal
                    const Row(
                      children: [
                        SizedBox(
                          width: 5,
                          height: 27,
                          child: ColoredBox(color: Color(0xFF2196F3)),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Jadwal Kuliah',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Jadwal responsif
                    Wrap(
                      spacing: 4,
                      runSpacing: 2,
                      children: jadwalDummy.map((mk) {
                        return SizedBox(
                          width: lebarKartu,
                          child: KartuMataKuliah(
                            mk: mk,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.detail,
                                arguments: mk,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
