import 'package:flutter/material.dart';
import 'package:module_d/widgets/drawer.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: const Color.fromARGB(255, 10, 121, 211),
        title: Row(
          children: [
            Image.asset(
              "lib/assets/asean_logo.png",
              width: 50,
              height: 60,
            ),
            SizedBox(
              width: 4,
            ),
            Text(
              "Digital Hub",
              style: TextStyle(color: Colors.white),
            )
          ],
        ),
      ),
      drawer: DrawerPage(),
      body: Column(
        children: [
          Image.asset("lib/assets/main_banner.png"),
          Image.asset(
            "lib/assets/asean_logo.png",
            height: 120,
            width: 200,
          ),
          Text(
            "ASEAN Digital Hub",
            style: TextStyle(
                color: Color.fromARGB(255, 10, 121, 211), fontSize: 30),
          ),
          Text("Your gateway to summit updates and news"),
          SizedBox(
            height: 15,
          ),
          Text(
              textAlign: TextAlign.center,
              "Your gateway to ASEAN Summit updates, news,\n and media resources")
        ],
      ),
    );
  }
}
