import 'dart:convert';

import 'package:api_exp_391/todo_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class TodoPage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo'),
      ),
      body: FutureBuilder<List<TodoModel>>(
          future: getAllTodos(),
          builder: (_, snap){
            if(snap.connectionState==ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }

            if(snap.hasError){
              return Center(child: Text('Error: ${snap.error}'),);
            }

            if(snap.hasData){
              return snap.data!.isNotEmpty ? ListView.builder(
                itemCount: snap.data!.length,
                  itemBuilder: (_, index){

                TodoModel eachTodo = snap.data![index];
                return Card(
                  child: CheckboxListTile(
                      value: eachTodo.completed,
                      onChanged: (value){

                      },
                    title: Text(eachTodo.todo),
                  ),
                );
              }) : Center(
                child: Text("No Todos yet!"),
              );
            }

            return Container();

          }),
    );
  }

  Future<List<TodoModel>> getAllTodos() async{

    String url = "https://dummyjson.com/todos";

    http.Response res = await http.get(Uri.parse(url));

    if(res.statusCode==200){
      dynamic mData = jsonDecode(res.body);
      TodoDataModel todoDataModel = TodoDataModel.fromJson(mData);
      return todoDataModel.todos;
    } else {
      return [];
    }

  }
}