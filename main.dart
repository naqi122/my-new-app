import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
// ignore: depend_on_referenced_packages
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_new_app/Hive_service.dart';
import 'package:my_new_app/sharedPreferences.dart';
import 'firebase_options.dart';
import 'package:my_new_app/User_screen.dart';
// import 'package:my_new_app/firestore_services.dart';
import 'package:my_new_app/homescreen.dart';
import 'package:my_new_app/login.dart';
import 'package:my_new_app/signup.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('mybox');
  await Firebase.initializeApp(
    options: kIsWeb
       ? const FirebaseOptions(
            apiKey: "AIzaSyDW6JyxLOG8enQixB-OBzh6-ioi8TN7ZKo",
            authDomain: "login-project-839be.firebaseapp.com",
            databaseURL: "https://login-project-839be-default-rtdb.firebaseio.com",
            projectId: "login-project-839be",
            storageBucket: "login-project-839be.appspot.com",
            messagingSenderId: "324478004162",
            appId: "1:324478004162:web:712f6e756764d30b59445b",
            measurementId: "G-V8QYP583QD",
          )
        : DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}
class AuthWrapper extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    User? user = FirebaseAuth.instance.currentUser;

    if(user == null){
      return Login();
    }else{
      return MainLayout();
    }
  }
}

class MyApp  extends  StatelessWidget{
  
  @override
  Widget build(BuildContext context){
     return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthWrapper(),
     );
  }
}

class MainLayout extends StatefulWidget{
  @override
 State<MainLayout> createState() => _MainLayout();
}

class _MainLayout extends State<MainLayout>{
  int selectedIndex = 0;
   
   final screens = [
    HomepagewithTabs(),
    Userscreen(),
   ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0 ? 'Home' :
          selectedIndex == 1 ? 'Settings' :
          selectedIndex == 2 ? 'SignUp' : 
          'Users'
          ),
         
        backgroundColor: Colors.amber.shade600,
      ),
      drawer: Drawer(
         backgroundColor: Colors.blue.shade700,
          child: ListView(
            children: [
            DrawerHeader(
               decoration: BoxDecoration(
                color: Colors.yellow.shade400,
               ),
               child: Text(
                'Menu',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),  
               ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
                setState(() => selectedIndex = 0);},
            ),
           
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Users'),
              onTap: () { 
                Navigator.pop(context);
                setState(() => selectedIndex = 3);},
            ),
            IconButton(
            
              icon: Icon(Icons.logout_outlined),
              onPressed: () async {
              
                await LocalStorage.removeUsername();
                Hiveservice().deleteName();
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              }
            ),
            ],
          ),
          ),
          body: screens[selectedIndex],

          bottomNavigationBar:  BottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: (index) => setState(() => selectedIndex = index),
           selectedItemColor: Colors.blue.shade300,
           unselectedItemColor: Colors.grey.shade600,
            items: const[
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Users'),
            ] 
          ),
    );
  }
}

class HomepagewithTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
           Container(
            color: Colors.green.shade400,
            child: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home), text: 'Home'),
             
                Tab(icon: Icon(Icons.person), text: 'Users'),
              ],
            ),
            
          ),

          
          Expanded(
            child: TabBarView(
              children: [
                Homescreen(),      
                Userscreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
