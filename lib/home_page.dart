import 'dart:convert';

import 'package:api_exp_391/quote_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<QuoteModel> quotes = [];

  @override
  void initState() {
    super.initState();
    getQuotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quotes')),
      body: quotes.isNotEmpty
          ? ListView.builder(
        itemCount: quotes.length,
          itemBuilder: (context, index) => Card(
            child: ListTile(
              leading: Text("${quotes[index].id}."),
              title: Text(quotes[index].quote),
              subtitle: Text("- ${quotes[index].author}"),
            ),
          ))
          : Center(child: Text('No Quotes yet!!')),
    );
  }

  void getQuotes() async {
    String url = "https://dummyjson.com/quotes";

    http.Response res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      dynamic mData = jsonDecode(res.body);
      quotes = QuoteDataModel.fromJson(mData).quotes;
      setState(() {});
    }
  }
}
