import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onExit;

  const ProfileScreen({super.key, required this.onExit});

  static const Color navy = Color(0xFF06152B);
  static const Color navyLight = Color(0xFF0A2345);
  static const Color blueIcon = Color(0xFF10427D);

  void _konfirmasiKeluar(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: navyLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Kembali ke Beranda?',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          content: const Text(
            'Apakah kamu yakin ingin kembali ke Beranda?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal', style: TextStyle(color: Colors.white)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onExit();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Ya, Kembali'),
            ),
          ],
        );
      },
    );
  }

  Widget _profileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A2345), Color(0xFF020D20)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: navyLight),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const CircleAvatar(
              radius: 43,
              backgroundImage: AssetImage('assets/images/avt.jpeg'),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Oktarina Safira',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF16A34A).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF22C55E).withValues(alpha: 0.5),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.verified, color: Color(0xFF4ADE80), size: 17),
                SizedBox(width: 7),
                Text(
                  'Mahasiswa Aktif',
                  style: TextStyle(
                    color: Color(0xFF4ADE80),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            '24552011100',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // Kartu Semester dan Kelas
  // Tulisan berada di atas isiannya
  Widget _academicCard({required String title, required String value}) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: navyLight),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: blueIcon,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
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

  Widget _academicSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Row(
          children: [
            SizedBox(
              width: 5,
              height: 27,
              child: ColoredBox(color: Color(0xFF2196F3)),
            ),
            SizedBox(width: 10),
            Text(
              'Informasi Akademik',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Semester dan Kelas
        Row(
          children: [
            Expanded(
              child: _academicCard(title: 'Semester', value: '5'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _academicCard(title: 'Kelas', value: 'TIF RP 24'),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Informasi akademik lainnya
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF071629),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: navyLight),
          ),
          child: Column(
            children: [
              _infoTile(
                icon: Icons.school,
                title: 'Program Studi',
                value: 'Teknik Informatika',
              ),
              const Divider(color: Color(0xFF193451), height: 1),
              _infoTile(
                icon: Icons.laptop,
                title: 'Kelas Lengkap',
                value: 'TIF RP 24 CID A',
              ),
              const Divider(color: Color(0xFF193451), height: 1),
              _infoTile(
                icon: Icons.account_balance,
                title: 'Konsentrasi',
                value: 'CID (Creative Information Development)',
              ),
              const Divider(color: Color(0xFF193451), height: 1),
              _infoTile(
                icon: Icons.account_balance,
                title: 'Universitas',
                value: 'Universitas Teknologi Bandung',
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Tombol kembali ke Beranda
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _konfirmasiKeluar(context),
            icon: const Icon(Icons.logout),
            label: const Text('Kembali ke Beranda'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: const BorderSide(color: Colors.red, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Profil Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 750;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 28 : 16,
              vertical: 18,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: 300, child: _profileCard()),
                          const SizedBox(width: 24),
                          Expanded(child: _academicSection(context)),
                        ],
                      )
                    : Column(
                        children: [
                          _profileCard(),
                          const SizedBox(height: 22),
                          _academicSection(context),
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
