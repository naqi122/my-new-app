import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:my_new_app/Hive_service.dart';
import 'package:my_new_app/sharedPreferences.dart';
import 'package:my_new_app/login.dart';

class Homescreen extends StatefulWidget {
  @override
  State<Homescreen> createState() => _homescreen();
}

class _homescreen extends State<Homescreen> {
  final DatabaseReference databaseref =
      FirebaseDatabase.instance.ref("users");
    
    String username = '';

    @override
    void initState(){
      super.initState();
      loadusername();
    }
     
     void loadusername() async{

      String? name= await LocalStorage.getUsername();
     
      String? name1 = Hiveservice().getName();  

      // if(!mounted) return;
      setState((){
         username = name1 ?? name ?? 'Guest';
      });
     
     }

  void createUser() {
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    databaseref.child(id).set({
      'name': 'naqi',
      'age': 20,
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Text(
            'Welcome to here $username',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.red.shade400,
            ),
          ),
          SizedBox(height: 30),

          ElevatedButton(
            onPressed: createUser,
            child: Text("Add User"),
          ),

          SizedBox(height: 20),

          // ✅ First GridView
          SizedBox(
            height: 400, // fixed height
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: 20,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(20),
                  color: Colors.blue.shade400,
                );
              },
            ),
          ),

          SizedBox(height: 30),

          // ✅ Second GridView
          SizedBox(
            height: 400, // fixed height
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 15,
                childAspectRatio: 1,
              ),
              itemCount: 2,
              itemBuilder: (context, index) {
                return Container(
                  color: Colors.white,
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  child: Image.asset(
                    'assets/images/burger.jpg',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 10),
          Text(
            'Burger',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 30),

          // ✅ StreamBuilder ListView
          SizedBox(
            height: 300, // fixed height to avoid render box error
            child: StreamBuilder(
              stream: databaseref.onValue,
              builder: (context, snapshot) {
                if (!snapshot.hasData ||
                    snapshot.data!.snapshot.value == null) {
                  return Center(child: Text('No Data Found'));
                }

                final data = snapshot.data!.snapshot.value;
                if (data is! Map) return Center(child: Text("No data found"));

                Map<dynamic, dynamic> users = Map<dynamic, dynamic>.from(data);
                List items = users.entries.toList();

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        title: Text(items[index].value['name']),
                        subtitle: Text("Age: ${items[index].value['age']}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () {
                                databaseref
                                    .child(items[index].key)
                                    .update({'name': 'Updated User'});
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () {
                                databaseref.child(items[index].key).remove();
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
      ),
    )
    );
  }
}
