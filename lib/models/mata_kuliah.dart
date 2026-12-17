class MataKuliah {
  final String kode;
  final String nama;
  final int sks;
  final String hari;
  final String jam;
  final String ruang;
  final String dosen;

  const MataKuliah({
    required this.kode,
    required this.nama,
    required this.sks,
    required this.hari,
    this.jam = '-',
    this.ruang = '-',
    this.dosen = '-',
  });
}
