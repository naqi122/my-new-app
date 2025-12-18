// import 'package:cloud_firestore/cloud_firestore.dart';

// class FirestoreUserService {
//    final FirebaseFirestore db = FirebaseFirestore.instance;

//    Future<void> addUser(String name, int age) async{
//     await db.collection("Users").add({
//        "name": name,
//        "age": age,
//        "CreatedAt": DateTime.now(),
//     });
//    }

//    Future<void> UpdateUser(String docId, String newName) async {
//     await db.collection("Users").doc(docId).update({
//       "name": newName,
//     });
//    }

//    Future<void> DeleteUser(String docId) async{
//     await db.collection("Users").doc(docId).delete();
//    }


//    Future<QuerySnapshot> getAdults(){
//     return db.collection("Users").where("age", isGreaterThan: 18).get(); 
//    }

//    Stream<QuerySnapshot> getUsersStream(){
//     return db.collection("users").snapshots();
//    }

//    Stream<QuerySnapshot> OrderbyAge(){
//     return db.collection("Users").orderBy("age").snapshots();
//    }

// }