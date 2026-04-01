import 'package:flutter/material.dart';

void main() {
  runApp(const EmployeeCardApp());
}

class EmployeeCardApp extends StatelessWidget {
  const EmployeeCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CardPage(),
    );
  }
}

class CardPage extends StatelessWidget {
  const CardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: 320,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/amanalogo.png',
                        width: 30,
                        height: 30,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text("Eastern Province Municipality"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('assets/profileBA.png'),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Basma Aljaafer",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const Divider(),

                const Text("Employee ID: 213141"),

                const SizedBox(height: 10),

                const Text("App Developer"),

                const Divider(),

                const Text("Expiry Date: 12/31/2026"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
