import 'package:flutter/material.dart';

class WorkflowSection extends StatelessWidget {
  const WorkflowSection({super.key});

  Widget step(String number, String title, String desc) {
    return SizedBox(
      width: 260,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue.shade100),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              number,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff3563E9),
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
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
            "CARA KERJA",
            style: TextStyle(
              color: Color(0xff3563E9),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Alur Sistem yang Jelas",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              step(
                "01",
                "Daftar / Login",
                "Siswa, guru, dan perusahaan masuk ke sistem sesuai perannya.",
              ),
              const SizedBox(width: 40),
              step(
                "02",
                "Input Data Magang",
                "Admin sekolah mengatur jadwal dan penempatan siswa.",
              ),
              const SizedBox(width: 40),
              step(
                "03",
                "Monitoring Kegiatan",
                "Siswa mengisi logbook dan guru melakukan validasi.",
              ),
              const SizedBox(width: 40),
              step(
                "04",
                "Laporan & Evaluasi",
                "Sistem menghasilkan laporan magang otomatis.",
              ),
            ],
          )
        ],
      ),
    );
  }
}