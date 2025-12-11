import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  bool isLoading = false;

  int? selectedUserId;
  final List<int> userWithTodos = [1, 5, 10];

  Future<void> addTodoForUser(int userId) async {
    var url = Uri.parse("https://dummyjson.com/todos/add");

    var payload = {
      "todo": "Todo pertama untuk user $userId",
      "completed": false,
      "userId": userId,
    };

    try {
      await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(payload),
      );
    } catch (e) {
      print("Gagal menambah todo: $e");
    }
  }

  Future<void> prosesRegister() async {
    setState(() {
      isLoading = true;
    });

    Map<String, dynamic> dataUser = {
      "firstName": firstNameController.text,
      "lastName": lastNameController.text,
      "age": int.tryParse(ageController.text) ?? 0,
      "email": emailController.text,
    };

    var uri = Uri.parse("https://dummyjson.com/users/add");

    try {
      var response = await http.post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(dataUser),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        var body = jsonDecode(response.body);

        int userId;

        if (selectedUserId != null) {
          userId = selectedUserId!;
        } else {
          userId = body["id"];

          await addTodoForUser(userId);
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Berhasil Mendaftar: ${body['firstName']}")),
        );

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacementNamed(context, "/todo", arguments: userId);
        });
      } else {
        throw Exception("Gagal mendaftar! Status: ${response.statusCode}");
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              SizedBox(height: 50),
              Text(
                "Form Register",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 25),

              DropdownButtonFormField<int>(
                value: selectedUserId,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Pilih User Dengan Todo (Opsi)",
                ),
                items: userWithTodos
                    .map(
                      (u) => DropdownMenuItem(
                        value: u,
                        child: Text("User ID $u (Punya Todo)"),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    selectedUserId = v;
                  });
                },
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: firstNameController,
                decoration: InputDecoration(
                  hintText: "Masukkan First Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextFormField(
                controller: lastNameController,
                decoration: InputDecoration(
                  hintText: "Masukkan Last Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Masukkan Age",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "Masukkan Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 52, 77, 189),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: isLoading ? null : prosesRegister,
                  child: isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text("Daftar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
