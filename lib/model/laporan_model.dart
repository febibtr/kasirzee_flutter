class Laporan {
  final int id;
  final int penggunaId;
  final String judul;
  final String? deskripsi;
  final String tanggal;

  Laporan({
    required this.id,
    required this.penggunaId,
    required this.judul,
    this.deskripsi,
    required this.tanggal,
  });

  factory Laporan.fromJson(Map<String, dynamic> json) {
    return Laporan(
      id: json['id'],
      penggunaId: json['pengguna_id'],
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      tanggal: json['tanggal'],
    );
  }
}
