import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'editdata.dart';
import 'main.dart';

class Detail extends StatefulWidget {
  final List list;
  final int index;
  Detail({required this.list, required this.index});

  @override
  _DetailState createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  
  void deleteData() {
    var url = "http://10.72.210.5:8080/api/api_pendidikan/${widget.list[widget.index]['id']}";
    http.delete(Uri.parse(url));
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => Home()), (route) => false
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Pendidikan")),
      body: Center(
        child: Card(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.list[widget.index]['nama'], style: TextStyle(fontSize: 20)),
              Text("Tingkatan: ${widget.list[widget.index]['tingkatan']}"),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => EditData(list: widget.list, index: widget.index))
                    ),
                    child: Text("EDIT"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => deleteData(),
                    child: Text("DELETE"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}