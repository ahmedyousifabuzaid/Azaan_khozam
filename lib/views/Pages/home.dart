import 'package:flutter/material.dart';
import 'package:khozam/Modal/alaram_Azan.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/views/Widgets/buttons.dart';
import 'package:khozam/views/Widgets/date_day.dart';
import 'package:khozam/views/Widgets/moaqeet.dart';
import 'package:khozam/views/Widgets/newphoto.dart';
import 'package:khozam/views/Widgets/settingazan.dart';
import 'package:khozam/views/Widgets/timersFard.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: GestureDetector(
            onTap: () => playaudio(),
            child: const CircleAvatar(
              backgroundImage: AssetImage(
                'assets/ahmedy.jpg',
              ), // Use your image path
              radius: 18,
            ),
          ),
        ),
        title: const Center(
          child: Text(
            'آذان قرية خزام',
            style: TextStyle(
              color: Color.fromRGBO(150, 246, 112, 1),
              fontSize: 35,
              fontWeight: FontWeight.bold,
              fontFamily: "Lalezar",
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const Settingazan();
                  },
                ),
              );
            },
            icon: const Icon(Icons.settings, color: scaffoldcolor, size: 30),
          ),
        ],
        backgroundColor: AppBarcolor,
      ),
      body: const Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Date_day(),
            SizedBox(height: 5),
            Imagemosque(),
            Buttons(),
            SizedBox(height: 5),
            Moaqeet(),
            Timersfard(),
          ],
        ),
      ),
    );
  }
}
