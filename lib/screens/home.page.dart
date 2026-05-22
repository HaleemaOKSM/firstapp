import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
   HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter =0 ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      title: Text("Home Page", 
      style: TextStyle(color: const Color.fromARGB(255, 246, 246, 246), fontSize: 30),
      ),
      backgroundColor:  Color.fromARGB(255, 2, 143, 213),
    ),
    drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
        DrawerHeader(
          decoration: BoxDecoration(color: const Color.fromARGB(255, 0, 194, 253)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar( 
                radius: 30,
                backgroundImage: AssetImage("images/avatar.jpg"),
              ),
              Text("Avatar name", 
              style: TextStyle(fontSize: 25, color: Colors.white, fontStyle: FontStyle.italic),
              ),
              Text("Avatar desc", 
              style: TextStyle(fontSize: 15, color: Colors.white, fontStyle: FontStyle.italic),
              )
            ],
          )
        ),
        Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),

        ListTile(
          leading: Icon(
            Icons.home,
            color: Color.fromARGB(255, 0, 194, 253),
          ),
          title: Text("Covid Tracker",
          style:  TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0), fontStyle: FontStyle.italic),
          ),
          onTap: () {
            Navigator.pushNamed(context, '/map');
          },
        ),
        Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),
         ListTile(
          leading: Icon(
            Icons.person,
            color: Color.fromARGB(255, 0, 194, 253),
          ),
          title: Text("Profile",
          style:  TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0), fontStyle: FontStyle.italic),
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),
         ListTile(
          leading: Icon(
            Icons.chat,
            color: Color.fromARGB(255, 0, 194, 253),
          ),
          title: Text("Enset Chatbot",
          style:  TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0), fontStyle: FontStyle.italic),
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),
                ListTile(
          leading: Icon(
            Icons.settings,
            color: Color.fromARGB(255, 0, 194, 253),
          ),
          title: Text("Settings",
          style:  TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0), fontStyle: FontStyle.italic),
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),
                ListTile(
          leading: Icon(
            Icons.logout,
            color: Color.fromARGB(255, 0, 194, 253),
          ),
          title: Text("Log OUT",
          style:  TextStyle(fontSize: 18, color: const Color.fromARGB(255, 0, 0, 0), fontStyle: FontStyle.italic),
          ),
          onTap: () {
            Navigator.pop(context);
          },
        ),
       Divider(thickness: 2, color: const Color.fromARGB(255, 0, 194, 253)),

      ],
      ),
    ),
    body: Center(
      child: Text(
        "Welcome to the home page",
        style: TextStyle(color: Colors.blue, fontSize: 20),
        textAlign: TextAlign.center,
      ),
    ),
    
    );
  }
}