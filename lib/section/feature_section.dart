import 'package:flutter/material.dart';
import '../widget/feature_card.dart';

class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(
          vertical: 100, horizontal: 40),

      child: Column(
        children: [

          const Text(
            "FITUR UTAMA",
            style: TextStyle(
              color: Color(0xff3563E9),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Semua yang Anda Butuhkan",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 30,
            runSpacing: 30,
            children: const [

              FeatureCard(
                icon: Icons.people,
                title: "Manajemen Data Siswa",
                desc:
                "Kelola profil, penempatan, dan status magang siswa.",
              ),

              FeatureCard(
                icon: Icons.location_on,
                title: "Monitoring Kegiatan",
                desc:
                "Pantau kehadiran dan progress harian siswa.",
              ),

              FeatureCard(
                icon: Icons.menu_book,
                title: "Logbook Digital",
                desc:
                "Catatan kegiatan harian siswa yang tervalidasi.",
              ),

              FeatureCard(
                icon: Icons.dashboard,
                title: "Dashboard Guru",
                desc:
                "Pemantauan siswa secara real-time.",
              ),

              FeatureCard(
                icon: Icons.business,
                title: "Portal Perusahaan",
                desc:
                "Akses mitra untuk evaluasi siswa.",
              ),

              FeatureCard(
                icon: Icons.picture_as_pdf,
                title: "Export PDF",
                desc:
                "Generate laporan magang otomatis.",
              ),
            ],
          )
        ],
      ),
    );
  }
}