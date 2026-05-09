import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'main.dart';

class EditData extends StatefulWidget {
  final List list;
  final int index;
  EditData({required this.list, required this.index});

  @override
  _EditDataState createState() => _EditDataState();
}

class _EditDataState extends State<EditData> {
  late TextEditingController controllerNama;
  late TextEditingController controllerTingkatan;
  late TextEditingController controllerTahunMasuk;
  late TextEditingController controllerTahunKeluar;

  @override
  void initState() {
    controllerNama = TextEditingController(text: widget.list[widget.index]['nama']);
    controllerTingkatan = TextEditingController(text: widget.list[widget.index]['tingkatan']);
    controllerTahunMasuk = TextEditingController(text: widget.list[widget.index]['tahun_masuk'].toString());
    controllerTahunKeluar = TextEditingController(text: widget.list[widget.index]['tahun_keluar'].toString());
    super.initState();
  }

  void editData() {
    var url = "http://10.72.210.5:8080/api/api_pendidikan/${widget.list[widget.index]['id']}";
    http.put(Uri.parse(url), body: {
      "nama": controllerNama.text,
      "tingkatan": controllerTingkatan.text,
      "tahun_masuk": controllerTahunMasuk.text,
      "tahun_keluar": controllerTahunKeluar.text,
    });
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => Home()), (route) => false
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Data")),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            TextField(controller: controllerNama, decoration: InputDecoration(labelText: "Nama")),
            TextField(controller: controllerTingkatan, decoration: InputDecoration(labelText: "Tingkatan")),
            TextField(controller: controllerTahunMasuk, decoration: InputDecoration(labelText: "Tahun Masuk")),
            TextField(controller: controllerTahunKeluar, decoration: InputDecoration(labelText: "Tahun Keluar")),
            ElevatedButton(onPressed: editData, child: Text("Simpan Perubahan"))
          ],
        ),
      ),
    );
  }
}