import 'package:assignment/data/data_controller.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';

class ShowDataScreen extends StatefulWidget {
  const ShowDataScreen({super.key});

  @override
  State<ShowDataScreen> createState() => _ShowDataScreenState();
}

class _ShowDataScreenState extends State<ShowDataScreen> {

  final controller = DataController.instance;
  late Future<QuerySnapshot> futureUsers;

  void initState(){
    super.initState();
     futureUsers = controller.getUsers();
  }
  void refresh() {
    setState(() => futureUsers = controller.getUsers());
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Data List'),
      ),
      body:FutureBuilder(
        future: futureUsers,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator());
          }
          if(snapshot.hasError){
            return Center(child: Text("Error: ${snapshot.error}"));

          }

          final users = snapshot.data?.docs ??[];
          if (users.isEmpty) return const Center(child: Text("No data"));

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final data = user.data() as Map<String, dynamic>;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.black26,
                      child:  Icon(Icons.person , color: Colors.black,)),
                    title: Text(data["fullName"]!),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data["email"]!),
                        Text(data["phone"]!),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () async {
                        await controller.deleteUser(user.id);
                        setState(() {
                          futureUsers = controller.getUsers();
                       });
                        },
                       icon: Icon(Icons.delete, color: Colors.red)),
                  ),
                ),
              );
            },
          );
        }
      )

    );
  }
}
