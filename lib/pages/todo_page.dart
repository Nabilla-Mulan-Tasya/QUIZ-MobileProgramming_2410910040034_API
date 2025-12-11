import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/todo_model.dart';

class TodoPage extends StatefulWidget {
  TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  bool isLoading = true;
  bool isError = false;

  List<TodoModel> listTodos = [];
  int? userId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    userId = ModalRoute.of(context)!.settings.arguments as int;

    getTodos();
  }

  Future<void> getTodos() async {
    setState(() {
      isLoading = true;
      isError = false;
    });

    var url = Uri.parse("https://dummyjson.com/users/$userId/todos");

    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);

        listTodos = (jsonData["todos"] as List)
            .map((e) => TodoModel.fromJson(e))
            .toList();

        setState(() {});
      } else {
        listTodos = [];
      }
    } catch (e) {
      setState(() {
        isError = true;
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To Do List"),
        backgroundColor: Color.fromARGB(255, 52, 139, 189),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            if (isLoading) Center(child: CircularProgressIndicator()),

            if (!isLoading && !isError && listTodos.isEmpty)
              Center(
                child: Text(
                  "Belum ada Todo untuk user ini",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

            if (isError)
              Center(
                child: Text(
                  "Terjadi kesalahan saat memuatkan data",
                  style: TextStyle(color: Colors.red, fontSize: 18),
                ),
              ),

            if (!isLoading && !isError && listTodos.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: listTodos.length,
                  itemBuilder: (context, index) {
                    var todo = listTodos[index];

                    return Card(
                      elevation: 2,
                      child: ListTile(
                        leading: Icon(
                          todo.completed ? Icons.check_circle : Icons.cancel,
                          color: todo.completed ? Colors.green : Colors.red,
                          size: 28,
                        ),
                        title: Text(
                          todo.todo,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: todo.completed ? Colors.green : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import '../model/todo_model.dart';

// class TodoPage extends StatefulWidget {
//   const TodoPage({super.key});

//   @override
//   State<TodoPage> createState() => _TodoPageState();
// }

// class _TodoPageState extends State<TodoPage> {
//   bool isLoading = true;
//   bool isError = false;

//   List<TodoModel> listTodos = [];
//   int? userId;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     userId = ModalRoute.of(context)!.settings.arguments as int;

//     getTodos();
//   }

//   Future<void> getTodos() async {
//     setState(() {
//       isLoading = true;
//       isError = false;
//     });

//     var url = Uri.parse("https://dummyjson.com/users/$userId/todos");

//     try {
//       var response = await http.get(url);

//       if (response.statusCode == 200) {
//         var jsonData = jsonDecode(response.body);

//         List<dynamic> data = jsonData["todos"];
//         listTodos = data.map((e) => TodoModel.fromJson(e)).toList();

//         setState(() {});
//       } else {
//         throw Exception("Status: ${response.statusCode}");
//       }
//     } catch (e) {
//       setState(() {
//         isError = true;
//       });
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("To Do List"),
//         backgroundColor: Color.fromARGB(255, 52, 104, 189),
//         foregroundColor: Colors.white,
//       ),

//       body: Padding(
//         padding: EdgeInsets.all(10),
//         child: Column(
//           children: [
//             if (isLoading)
//               Center(child: CircularProgressIndicator()),

//             if (isError)
//               Center(
//                 child: Text(
//                   "Gagal memuat data",
//                   style: TextStyle(color: Colors.red, fontSize: 18),
//                 ),
//               ),

//             if (!isLoading && !isError)
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: listTodos.length,
//                   itemBuilder: (context, index) {
//                     var todo = listTodos[index];

//                     return Card(
//                       elevation: 2,
//                       child: ListTile(
//                         leading: Icon(
//                           todo.completed
//                               ? Icons.check_circle
//                               : Icons.cancel,
//                           color:
//                               todo.completed ? Colors.green : Colors.red,
//                           size: 28,
//                         ),
//                         title: Text(
//                           todo.todo,
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w500,
//                             color:
//                                 todo.completed ? Colors.green : Colors.black,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
