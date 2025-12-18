import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class Userscreen extends StatefulWidget {
  @override
  State<Userscreen> createState() => _Userscreen();
}

class _Userscreen extends State<Userscreen> {
  final DatabaseReference databaseref =
      FirebaseDatabase.instance.ref("users");

  String searchText = "";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search by name...",
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (val) {
              setState(() {
                searchText = val.toLowerCase();
              });
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: ElevatedButton.icon(
            onPressed: () {
              String id = DateTime.now().millisecondsSinceEpoch.toString();
              databaseref.child(id).set({'name': 'Naqi', 'age': 20});
            },
            icon: Icon(Icons.add),
            label: Text("Add User"),
          ),
        ),
        SizedBox(height: 10),
        Expanded(
          child: StreamBuilder(
            stream: databaseref.onValue,
            builder: (context, snapshot) {
              if (!snapshot.hasData ||
                  snapshot.data!.snapshot.value == null) {
                return Center(child: Text("No data found"));
              }

              final data = snapshot.data!.snapshot.value;
              if (data is! Map) return Center(child: Text("No data found"));

              Map<dynamic, dynamic> users = Map<dynamic, dynamic>.from(data);
              var filteredUsers = users.entries.where((u) =>
                  (u.value['name']?.toString().toLowerCase() ?? '')
                      .contains(searchText)).toList();

              if (filteredUsers.isEmpty)
                return Center(child: Text("No matching user"));

              return ListView.builder(
                itemCount: filteredUsers.length,
                itemBuilder: (context, index) {
                  var user = filteredUsers[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      title: Text(user.value["name"]),
                      subtitle: Text("Age: ${user.value["age"]}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              databaseref
                                  .child(user.key)
                                  .update({'name': 'Ali'});
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              databaseref.child(user.key).remove();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
