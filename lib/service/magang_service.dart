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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            "Manajemen Siswa Magang",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              color: Colors.white,

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // ✅ fix overflow
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: MediaQuery.of(context).size.width,
                  ),

                  child: SingleChildScrollView(
                    child: DataTable(
                      columnSpacing: 30,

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
  SizedBox(
    width: 150, // batas lebar
    child: Text(
      d["siswa"]?["nama"] ?? "-",
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    ),
  ),
),
                          DataCell(
  SizedBox(
    width: 150, // batas lebar
    child: Text(
      d["siswa"]?["kelas"] ?? "-",
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    ),
  ),
),
                         DataCell(
  SizedBox(
    width: 150, // batas lebar
    child: Text(
      d["dudi"]?["nama_perusahaan"] ?? "-",
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    ),
  ),
),
DataCell(
  SizedBox(
    width: 120,
    child: Text(
      d["status"] ?? "-",
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    ),
  ),
),

                          ],
                        );
                      }).toList(),

                    ),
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