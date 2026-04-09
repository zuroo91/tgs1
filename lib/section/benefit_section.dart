import 'package:flutter/material.dart';

class BenefitSection extends StatelessWidget {
  const BenefitSection({super.key});

  Widget benefitCard(String title, List<String> items) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 20),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: Color(0xff3563E9),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      e,
                      style: const TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 120),
      child: Column(
        children: [
          const Text(
            "MANFAAT",
            style: TextStyle(
              color: Color(0xff3563E9),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Dirancang untuk Semua Pihak",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              benefitCard("Siswa", [
                "Logbook digital yang mudah diisi",
                "Informasi penempatan transparan",
                "Akses catatan penilaian",
              ]),
              const SizedBox(width: 30),
              benefitCard("Guru Pembimbing", [
                "Monitoring real-time",
                "Validasi logbook cepat",
                "Rekap nilai otomatis",
              ]),
              const SizedBox(width: 30),
              benefitCard("Sekolah", [
                "Manajemen magang terpusat",
                "Data siswa dan DUDI",
                "Laporan kegiatan satu pintu",
              ]),
              const SizedBox(width: 30),
              benefitCard("Perusahaan Mitra", [
                "Absensi digital berbasis sistem",
                "Komunikasi dengan guru",
                "Penilaian siswa magang",
              ]),
            ],
          )
        ],
      ),
    );
  }
}