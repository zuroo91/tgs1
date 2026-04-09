import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.only(top: 160, bottom: 140),
      width: double.infinity,

      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xfff4f7ff),
            Color(0xffdfe7ff),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),

      child: Column(
        children: [

          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xffe8edff),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "Platform Magang Siswa SMK",
              style: TextStyle(
                color: Color(0xff3563E9),
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Kelola Program Magang",
            style: TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            "Lebih Cerdas",
            style: TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.bold,
              color: Color(0xff3563E9),
            ),
          ),

          const SizedBox(height: 20),

          const SizedBox(
            width: 600,
            child: Text(
              "SIMMAS menghubungkan siswa, guru pembimbing, dan perusahaan mitra dalam satu sistem yang modern, transparan, dan mudah digunakan.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3563E9),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 18),
                ),
                onPressed: () {},
                child: const Text("Mulai Sekarang"),
              ),

              const SizedBox(width: 16),

              OutlinedButton(
                onPressed: () {},
                child: const Text("Pelajari Lebih Lanjut"),
              )
            ],
          )
        ],
      ),
    );
  }
}