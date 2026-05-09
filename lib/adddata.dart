import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddData extends StatefulWidget {
  @override
  _AddDataState createState() => _AddDataState();
}

class _AddDataState extends State<AddData> {
  TextEditingController controllerNama = TextEditingController();
  TextEditingController controllerTingkatan = TextEditingController();
  TextEditingController controllerTahunMasuk = TextEditingController();
  TextEditingController controllerTahunKeluar = TextEditingController();

  Future<void> addData() async {
    var url = "http://10.72.210.5:8080/api/api_pendidikan";
    final response = await http.post(
      Uri.parse(url),
      body: {
        "nama": controllerNama.text,
        "tingkatan": controllerTingkatan.text,
        "tahun_masuk": controllerTahunMasuk.text,
        "tahun_keluar": controllerTahunKeluar.text,
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan data: ${response.statusCode}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Data")),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            TextField(
              controller: controllerNama,
              decoration: InputDecoration(labelText: "Nama Sekolah"),
            ),
            TextField(
              controller: controllerTingkatan,
              decoration: InputDecoration(labelText: "Tingkatan"),
            ),
            TextField(
              controller: controllerTahunMasuk,
              decoration: InputDecoration(labelText: "Tahun Masuk"),
            ),
            TextField(
              controller: controllerTahunKeluar,
              decoration: InputDecoration(labelText: "Tahun Keluar"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: addData, child: Text("Simpan")),
          ],
        ),
      ),
    );
  }
}
