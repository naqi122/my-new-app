import 'package:firebase_database/firebase_database.dart';

class UserService {
  final DatabaseReference databaseref =
    FirebaseDatabase.instance.ref("users");

void createUser(String id, String name,int age){
  databaseref.child(id).set({
     'name': name,
     'age': age,
  });
}    

Future<void> readUsers() async{
  DatabaseEvent event = await databaseref.once();
  print(event.snapshot.value);
}

void updateUsers(String id, String name){
  databaseref.child(id).update({
     'name': name,
  });
}

void deleteUsers(String id){
  databaseref.child(id).remove();
}

}