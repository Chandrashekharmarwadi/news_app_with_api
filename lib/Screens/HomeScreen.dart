import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:news_app_api/Model/news_model.dart';
import 'package:http/http.dart' as http;

class MyNewsApp extends StatefulWidget {
  const MyNewsApp({super.key});

  @override
  State<MyNewsApp> createState() => _MyNewsAppState();
}

class _MyNewsAppState extends State<MyNewsApp> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchNews();
  }

  Future<news_model> fetchNews() async {
    final url =
        "https://newsapi.org/v2/everything?q=apple&from=2025-12-13&to=2025-12-13&sortBy=popularity&apiKey=5841b25b552347a29f852f69a156084d";
    var respose = await http.get(Uri.parse(url));
    if (respose.statusCode == 200) {
      final result = jsonDecode(respose.body);
      return news_model.fromJson(result);
    } else {
      return news_model();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("News App"),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: fetchNews(),
        builder: (context, snapshots) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: snapshots.data!.articles![index].urlToImage!=null? NetworkImage(
                    "${snapshots.data!.articles![index].urlToImage}",
                  ):NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTl37Ha8cXj2c-sdAN1bfoPl31dXDgypc55Kw&s"),
                ),
                title: snapshots.data!.articles![index].title!=null ?Text("${snapshots.data!.articles![index].title}"):Text("Title Not Found"),
                subtitle: Text(
                  "${snapshots.data!.articles![index].description}",
                ),
              );
            },
            itemCount: snapshots.data!.articles!.length,
          );
        },
      ),
    );
  }
}
