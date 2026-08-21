import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../widgets/screen_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color generateRandomColorProfile() {
    List<Color> colors = [Colors.orange, Colors.purpleAccent, Colors.lightGreenAccent, Colors.cyan];
    return colors[DateTime.now().millisecondsSinceEpoch % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return ScreenHeader(
      branchIndex: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 20.0,
            backgroundColor: generateRandomColorProfile(),
            child: const Text("DH", style: TextStyle(color: Colors.black)),
          ),
          const SizedBox(width: 10.0),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome, Lab Assistant", style: TextStyle(fontSize: 14)),
              Text("Dhiyaul Haq", style: TextStyle(fontSize: 16)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          iconSize: 20.0,
          icon: const Badge(
            isLabelVisible: true,
            smallSize: 8.0,
            alignment: Alignment.topRight,
            backgroundColor: Colors.red,
            child: FaIcon(FontAwesomeIcons.bell),
          ),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            shape: const CircleBorder(),
            minimumSize: const Size(38.0, 38.0),
          ),
          onPressed: () {},
        ),
      ],
      child: const Center(child: Text('Home Content')),
    );
  }
}
