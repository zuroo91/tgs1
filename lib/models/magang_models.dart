class Magang {
  final int id;
  final String status;
  final String namaSiswa;
  final String namaTempat;
  final String tglMulai;
  final String tglSelesai;

  Magang({
    required this.id,
    required this.status,
    required this.namaSiswa,
    required this.namaTempat,
    required this.tglMulai,
    required this.tglSelesai,
  });

  

  factory Magang.fromJson(Map<String, dynamic> json) {
    return Magang(
      id: json["id"],
      status: json["status"] ?? "-",
      namaSiswa: json["siswa"]?["nama"] ?? "-",
      namaTempat: json["dudi"]?["nama_perusahaan"] ?? "-",

      tglMulai: json["tgl_mulai"] ?? "-",
      tglSelesai: json["tgl_selesai"] ?? "-",
    );
  }
}