







import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:sqllite/data/local/DBHelper.dart';
import 'package:sqllite/screens/NotesDisplayScreen.dart';
import 'package:sqllite/screens/inputScreens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        primaryColor: Colors.red, // This is optional if you use appBarTheme directly
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.green,   // 👈 Sets AppBar background
          foregroundColor: Colors.white, // 👈 Sets AppBar text/icon color
        ),
      ),

      initialRoute: 'NoteList',  // 👈 Initial route
      getPages: [
        GetPage(name: '/NoteList', page: () => MyHomePage()),
        GetPage(name: '/NoteInputScreen', page: () => NoteInputScreen()),
        GetPage(name: '/NoteDetailScreen', page: () => NoteDetailScreen()),
      ],
    //  home:  MyHomePage(),
    );
  }
}




class MyHomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
   return Home ();
  }
}

class Home extends State<MyHomePage> {



  DBHelper? dbRef;

  List<Map<String,dynamic>> allNotes =[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dbRef=DBHelper.getInstance();
    getNotes();

  }

  void getNotes() async{
   allNotes= await dbRef!.getAllNots();
   setState(() {

   });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes'),),

      body: allNotes.isNotEmpty ?
      ListView.builder(
        itemCount: allNotes.length,
          itemBuilder: (_, index) {
            return ListTile(
              leading: Icon(Icons.note),

                //Text("${allNotes[index][DBHelper.SerialNO]}"),
              title: Text(allNotes[index][DBHelper.Column_Note_Title]),
              subtitle: Text(allNotes[index][DBHelper.Column_Note_Discriprion]),
              onTap: (){
                Get.toNamed('/NoteDetailScreen',arguments: {
                  'title':allNotes[index][DBHelper.Column_Note_Title],
                  'description':allNotes[index][DBHelper.Column_Note_Discriprion]
                });
              },
              trailing: IconButton(onPressed: ()async{

                var id=allNotes[index][DBHelper.SerialNO];
                bool? chek=  await dbRef?.deleteNote(id: id);
                if(chek!){
                  getNotes();
                }

              }, icon: Icon(Icons.delete,
                color: Colors.green[300],
              ))
            );
          }
      )
          :
          Center(
            child: Text('no nots yet'),
          ),



      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var result = await Get.toNamed('/NoteInputScreen');

          if (result != null && result['save_result'] == true) {
            getNotes();
          }
        },
        // backgroundColor: Colors.deepPurple,
        // foregroundColor: Colors.white,
        child: Icon(Icons.add),


      ),






    );
  }
}


