import 'package:flutter/material.dart';
import '../widgets/profile_card.dart';
import '../widgets/interest_card.dart';
import '../models/interest_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<InterestModel> interests = [
    InterestModel(
      image: "assets/images/travel.jpg.png",
      title: "Travel",
      description: "Exploring new places around the world",
    ),
    InterestModel(
      image: "assets/images/photography.jpg.png",
      title: "Photography",
      description: "Capturing moments through the lens",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: const Text("Personal Profile"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              /// Profile Section
              ProfileCard(),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "Interests",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(child: Divider())
                ],
              ),

              const SizedBox(height: 20),

              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: interests.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .7,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return InterestCard(
                    model: interests[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}