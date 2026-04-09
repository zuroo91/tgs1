import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  Widget column(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              e,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xff08142c),
      padding: const EdgeInsets.symmetric(
        vertical: 80,
        horizontal: 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "SIMMAS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Sistem informasi terpadu untuk manajemen dan pelaporan program magang siswa SMK.",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    )
                  ],
                ),
              ),

              const Spacer(),

              column("PRODUCT", [
                "Features",
                "How it Works",
                "Benefits",
              ]),

              const SizedBox(width: 60),

              column("PLATFORM", [
                "Login",
                "Dokumentasi",
                "Panduan Pengguna",
              ]),

              const SizedBox(width: 60),

              column("PROYEK", [
                "UKK SMK Project",
                "SMK Pusat Keunggulan",
                "Powered by UBIG",
              ]),
            ],
          ),

          const SizedBox(height: 60),

          const Divider(color: Colors.white24),

          const SizedBox(height: 20),

          const Text(
            "© 2026 SIMMAS. All rights reserved.",
            style: TextStyle(color: Colors.white54),
          )
        ],
      ),
    );
  }
}