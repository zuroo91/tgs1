import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MagangPage extends StatefulWidget {
  const MagangPage({super.key});

  @override
  State<MagangPage> createState() => _MagangPageState();
}

class _MagangPageState extends State<MagangPage> {
  List data = [];

  Future getMagang() async {
    final res = await Supabase.instance.client
        .from("magang")
        .select("""
        id,
        status,
        tgl_mulai,
        tgl_selesai,
        siswa(nama,kelas),
        dudi(nama_perusahaan)
        """);

    setState(() {
      data = res;
    });
  }

  @override
  void initState() {
    super.initState();
    getMagang();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),

      // 🔥 FIX overflow utama
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Manajemen Siswa Magang",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          // 🔥 tetap pakai Expanded biar fleksibel
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),

              child: data.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : Scrollbar(
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: MediaQuery.of(context).size.width,
                          ),
                          child: SingleChildScrollView(
                            child: DataTable(
                              columnSpacing: 40,
                              headingRowColor:
                                  MaterialStateProperty.all(Colors.grey[200]),

                              columns: const [
                                DataColumn(label: Text("Nama Siswa")),
                                DataColumn(label: Text("Kelas")),
                                DataColumn(label: Text("Perusahaan")),
                                DataColumn(label: Text("Status")),
                              ],

                              rows: data.map<DataRow>((d) {
                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(d["siswa"]?["nama"] ?? "-"),
                                    ),
                                    DataCell(
                                      Text(d["siswa"]?["kelas"] ?? "-"),
                                    ),
                                    DataCell(
                                      Text(
                                          d["dudi"]?["nama_perusahaan"] ?? "-"),
                                    ),
                                    DataCell(
                                      Text(d["status"] ?? "-"),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}