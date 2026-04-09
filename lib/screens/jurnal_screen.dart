import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class JurnalPage extends StatefulWidget {
  const JurnalPage({super.key});

  @override
  State<JurnalPage> createState() => _JurnalPageState();
}

class _JurnalPageState extends State<JurnalPage> {

  List data = [];

  Future getJurnal() async {

    final res = await Supabase.instance.client
        .from("jurnal")
        .select("""
        id,
        kegiatan,
        kendala,
        status,
        siswa(nama)
        """);

    setState(() {
      data = res;
    });

  }

  Future approve(int id) async {

    await Supabase.instance.client
        .from("jurnal")
        .update({"status":"Approved"})
        .eq("id", id);

    getJurnal();
  }

  Future reject(int id) async {

    await Supabase.instance.client
        .from("jurnal")
        .update({"status":"Rejected"})
        .eq("id", id);

    getJurnal();
  }

  @override
  void initState() {
    super.initState();
    getJurnal();
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(30),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            "Approval Jurnal",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12,
                  )
                ],
              ),

              child: SingleChildScrollView(
                child: DataTable(

                  headingRowColor: MaterialStateProperty.all(
                    Colors.grey.shade200
                  ),

                  columns: const [

                    DataColumn(label: Text("Nama Siswa")),
                    DataColumn(label: Text("Kegiatan")),
                    DataColumn(label: Text("Kendala")),
                    DataColumn(label: Text("Status")),
                    DataColumn(label: Text("Aksi")),

                  ],

                  rows: data.map((d){

                    return DataRow(
                      cells: [

                        DataCell(
                          Text(d["siswa"]["nama"])
                        ),

                        DataCell(
                          Text(d["kegiatan"])
                        ),

                        DataCell(
                          Text(d["kendala"])
                        ),

                        DataCell(
                          Text(d["status"])
                        ),

                        DataCell(
                          Row(
                            children: [

                              IconButton(
                                icon: const Icon(
                                  Icons.check_circle,
                                  color: Colors.lightBlue,
                                ),
                                onPressed: (){
                                  approve(d["id"]);
                                },
                              ),

                              IconButton(
                                icon: const Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                ),
                                onPressed: (){
                                  reject(d["id"]);
                                },
                              ),

                            ],
                          ),
                        ),

                      ],
                    );

                  }).toList(),

                ),
              ),
            ),
          )

        ],
      ),
    );
  }
}