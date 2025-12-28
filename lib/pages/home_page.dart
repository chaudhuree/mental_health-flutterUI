import 'package:flutter/material.dart';
import 'package:mentalhealthui/widgets/icons_bar.dart';
import 'package:mentalhealthui/widgets/top_bar.dart';
import 'package:mentalhealthui/widgets/search_bar.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  void _handleNotificationTap() {
    // Handle notification tap
    // TODO: Implement notification functionality
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              TopBar(
                userName: "Chaudhuree",
                onNotificationTap: _handleNotificationTap,
              ),
              SearchBarWidget(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("How do you feel?", style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),
                  Icon(Icons.more_horiz, color: Colors.white,)
                ],
              ),
              SizedBox(height: 24),
              IconsBar()
            ],
          ),
        ),
      ),
    );
  }
}
