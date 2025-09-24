import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(brightness: Brightness.dark),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo, // LinkedIn blue
          elevation: 0, // flat look (LinkedIn style)
          title: Text(
            "LinkedIn",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          actionsIconTheme: IconThemeData(color: Colors.white), // white icons
          actions: [
            IconButton(
              icon: Icon(Icons.search), // search icon
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.notifications), // notification icon
              onPressed: () {},
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.person,
                  color: Colors.indigo,
                ), // profile avatar
              ),
            ),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: const Color.fromARGB(255, 27, 26, 26),
          unselectedItemColor: Colors.black,
          // elevation: 20,
          selectedFontSize: 14,
          unselectedFontSize: 12,
          showUnselectedLabels: true,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: "Network"),
            BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Post"),
            BottomNavigationBarItem(
              icon: Icon(Icons.notification_add),
              label: "Notification",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.cases_outlined),
              label: "Jobs",
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.import_contacts_sharp),
        ),
        body: Padding(
          padding: const EdgeInsets.all(30),

          child: Center(
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 142, 149, 224),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Abdul raheem",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
