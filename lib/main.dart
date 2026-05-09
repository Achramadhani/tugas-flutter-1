import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'adddata.dart';
import 'detail.dart';

void main() => runApp(MaterialApp(
      title: "Pendidikan App",
      home: Home(),
      debugShowCheckedModeBanner: false,
    ));

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Fungsi mengambil data dari API Laravel
  Future<List> getData() async {
    final response = await http.get(Uri.parse('http://10.72.210.5:8080/api/api_pendidikan'));
    return json.decode(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Pendidikan"),
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (BuildContext context) => AddData()),
          ).then((_) => setState(() {})); // Refresh saat kembali
        },
      ),
      body: FutureBuilder<List>(
        future: getData(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          return snapshot.hasData && snapshot.data!.isNotEmpty
              ? ItemList(list: snapshot.data!)
              : Center(child: Text("Tidak ada data."));
        },
      ),
    );
  }
}

class ItemList extends StatelessWidget {
  final List list;
  ItemList({required this.list});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, i) {
        return Card(
          margin: EdgeInsets.all(5),
          child: ListTile(
            leading: Icon(Icons.school),
            title: Text(list[i]['nama']),
            subtitle: Text("Tingkatan: ${list[i]['tingkatan']}"),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => Detail(list: list, index: i))
            ).then((_) => (context.findAncestorStateOfType<_HomeState>())?.setState(() {})),
          ),
        );
      },
    );
  }
}