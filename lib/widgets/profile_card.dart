import 'package:flutter/material.dart';
import 'info_tile.dart';

class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key});

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {

  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            CircleAvatar(
              radius: 60,
              backgroundImage:
              AssetImage("assets/images/profile.jpg.png"),
            ),

            SizedBox(height: 15),

            Text(
              "Mohammad Aiman",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "Flutter Developer",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 18,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Passionate about creating user-friendly and engaging digital experiences.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),

            Divider(height: 40),

            InfoTile(
              icon: Icons.email,
              text: "hil28171@gmail.com",
            ),

            SizedBox(height: 10),

            InfoTile(
              icon: Icons.phone,
              text: "+8801309752463",
            ),

            SizedBox(height: 25),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {
                        isFollowing = !isFollowing;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            isFollowing
                                ? "Followed Successfully"
                                : "Unfollowed",
                          ),
                        ),
                      );
                    },
                    child: Text(
                      isFollowing
                          ? "Following"
                          : "Follow",
                    ),
                  ),
                ),

                SizedBox(width: 15),

                Expanded(
                  child: OutlinedButton(
                    onPressed: () {

                      showDialog(
                        context: context,
                        builder: (_) {
                          return AlertDialog(
                            title: Text("Profile Details"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                Text("Name : John Doe"),
                                SizedBox(height: 10),

                                Text("Profession : Flutter Developer"),
                                SizedBox(height: 10),

                                Text("Email : john.doe@example.com"),
                                SizedBox(height: 10),

                                Text("Phone : +1234567890"),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Text("View Profile"),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}