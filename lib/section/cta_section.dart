import 'package:flutter/material.dart';

class CTASection extends StatefulWidget {

  final VoidCallback onStart;

  const CTASection({
    super.key,
    required this.onStart,
  });

  @override
  State<CTASection> createState() => _CTASectionState();
}

class _CTASectionState extends State<CTASection> {

  bool isHoveredGetStarted = false;

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 120,
        vertical: 80,
      ),
      color: const Color(0xFF2563EB),

      child: Column(
        children: [

          /// TITLE
          const Text(
            'Siap Digitalisasi Program Magang Anda?',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          /// DESCRIPTION
          const SizedBox(
            width: 600,
            child: Text(
              'Bergabunglah dan kelola kegiatan PKL/magang siswa secara profesional, transparan, dan terukur.',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 40),

          /// BUTTON
          MouseRegion(
            onEnter: (_) {
              setState(() {
                isHoveredGetStarted = true;
              });
            },
            onExit: (_) {
              setState(() {
                isHoveredGetStarted = false;
              });
            },

            child: GestureDetector(
              onTap: widget.onStart,

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),

                decoration: BoxDecoration(
                  color: isHoveredGetStarted
                      ? Colors.white
                      : Colors.transparent,

                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),

                  borderRadius: BorderRadius.circular(8),
                ),

                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 16,
                ),

                child: Text(
                  'Mulai Gunakan SIMMAS',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isHoveredGetStarted
                        ? const Color(0xFF2563EB)
                        : Colors.white,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}