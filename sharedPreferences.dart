// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  
  static Future<void> saveUsername(String username) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('username',username); 
  }
 
  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("username");
  }
  static Future<void> removeUsername() async{
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('username');
  }

}