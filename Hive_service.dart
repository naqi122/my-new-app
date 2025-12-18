// ignore: depend_on_referenced_packages
import 'package:hive/hive.dart';

class Hiveservice{

   final box = Hive.box('mybox');

   void saveName(String name){
    box.put('name', name);
   }

   String? getName(){
    return box.get('name');
   }

   void deleteName(){
     box.delete('name');
   }
}