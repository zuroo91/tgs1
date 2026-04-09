import 'package:flutter/material.dart';
import 'package:simmas/screens/login_screen.dart';

class Navbar extends StatelessWidget {

  final VoidCallback onHome;
  final VoidCallback onFeature;
  final VoidCallback onAbout;
  final VoidCallback onContact;

  const Navbar({
    super.key,
    required this.onHome,
    required this.onFeature,
    required this.onAbout,
    required this.onContact,
  });

  @override
  Widget build(BuildContext context) {

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 60),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            )
          ],
        ),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Row(
              children: [

                const Text(
                  "SIMMAS",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                navItem("Home", onHome),
                navItem("Features", onFeature),
                navItem("About", onAbout),
                navItem("Contact", onContact),

                const SizedBox(width: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff3563E9),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text("Log in"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(String text, VoidCallback onTap){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}