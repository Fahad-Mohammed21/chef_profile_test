import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 150,
                      width: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image(
                          image: AssetImage("Assest/assets/chef.png"),
                          width: 110,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text("Chef Sara", style: TextStyle(fontSize: 40)),
                        Text(
                          "Pastry Chef",
                          style: TextStyle(fontSize: 24, fontWeight: .w200),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            CustomIconStyle(icon: Icons.email),
                            SizedBox(width: 8),
                            CustomIconStyle(icon: Icons.phone),
                            SizedBox(width: 8),
                            CustomIconStyle(icon: Icons.chat),
                          ],
                        ),
                      ],
                    ),
                  ],
                ), // topSection
                SizedBox(height: 15),
                Text(
                  "About",
                  style: TextStyle(fontSize: 24, fontWeight: .w500),
                ),
                SizedBox(height: 8),
                Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                  style: TextStyle(fontSize: 15),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on, color: Colors.grey[700]),
                              Text(
                                "Address",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: .w500,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "Building 7, Street 12,Saudi Arabia, Riyadh",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[700],
                            ),
                          ),
                          SizedBox(height: 40),
                          Row(
                            children: [
                              Icon(Icons.schedule, color: Colors.grey[700]),
                              SizedBox(width: 2),
                              Text(
                                "Schedule",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: .w500,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "Saturday - Thursday 10:00 AM - 10:00 PM",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image(
                        image: AssetImage("Assest/assets/map.png"),
                        width: 150,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ), // bottomSection
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomIconStyle extends StatelessWidget {
  const CustomIconStyle({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFF08A5D);
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: orange.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: orange, size: 32),
    );
  }
}
