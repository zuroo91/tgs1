import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int totalSiswa = 0;
  int siswaMagang = 0;
  int jurnalHariIni = 0;

  List magangList = [];

  Future loadData() async {

    final supabase = Supabase.instance.client;

    final siswa = await supabase.from("siswa").select();

    final magang = await supabase
        .from("magang")
        .select("""
          *,
          siswa(nama),
          dudi(nama_perusahaan)
        """)
        .order("id", ascending: false);

    final jurnal = await supabase.from("jurnal").select();

    setState(() {
      totalSiswa = siswa.length;
      siswaMagang = magang.where((e) => e["status"] == "Aktif").length;
      jurnalHariIni = jurnal.length;
      magangList = magang;
    });

  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Widget card(String title, String value, IconData icon) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10)
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: const Color(0xff3563E9),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 5),
              Text(value,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  Widget magangCard(Map item) {

    final status = item["status"] ?? "-";

    final namaSiswa = item["siswa"]?["nama"] ?? "-";
    final namaTempat = item["dudi"]?["nama_perusahaan"] ?? "-";

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Expanded( // 🔥 TAMBAHAN
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xff3563E9),
                  child: Icon(Icons.school, color: Colors.white),
                ),
                const SizedBox(width: 15),

                Expanded( // 🔥 TAMBAHAN
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        namaSiswa,
                        overflow: TextOverflow.ellipsis, // 🔥 TAMBAHAN
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        namaTempat,
                        overflow: TextOverflow.ellipsis, // 🔥 TAMBAHAN
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "${item["tanggal_mulai"] ?? "-"} - ${item["tanggal_selesai"] ?? "-"}",
                        overflow: TextOverflow.ellipsis, // 🔥 TAMBAHAN
                        style: const TextStyle(color: Colors.grey),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: status == "Aktif"
                  ? Colors.green.shade100
                  : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              overflow: TextOverflow.ellipsis, // 🔥 TAMBAHAN
              style: TextStyle(
                color: status == "Aktif"
                    ? Colors.lightBlue
                    : Colors.black54,
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),

      body: Padding(
        padding: const EdgeInsets.all(30),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                "Dashboard Guru",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  card("Total Siswa", totalSiswa.toString(), Icons.people),
                  card("Siswa Magang", siswaMagang.toString(), Icons.work),
                  card("Jurnal", jurnalHariIni.toString(), Icons.book),
                ],
              ),

              const SizedBox(height: 40),

              const Text(
                "Magang Terbaru",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Column(
                children: magangList.map((item) {
                  return magangCard(item);
                }).toList(),
              ),

            ],
          ),
        ),
      ),
    );
  }
}