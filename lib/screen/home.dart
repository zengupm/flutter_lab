// Adapted from Kyle Boudville's SSW3301 lab.
import 'package:flutter/material.dart';
import 'package:lab/block.dart';

// Create the home screen.
class Home extends StatelessWidget {
  const Home({super.key});

  // Student name and profile image.
  static const name = 'Zeng LiXin';
  static const photo = 'assets/images/stailvell.webp';

  // Print a greeting when the button is pressed.
  void doSomething(String name) {
    debugPrint('Hello $name');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Application header.
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Print greeting',
          onPressed: () {
            doSomething(name);
          },
          icon: const Icon(Icons.admin_panel_settings),
        ),
        centerTitle: true,
        title: const Text('My first App'),
      ),

      // Allow scrolling on smaller screens.
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Display the circular profile image.
              ClipOval(
                child: Image.asset(
                  photo,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 30),

              // Display the student name.
              const Text(
                name,
                style: TextStyle(
                  color: Color.fromARGB(255, 6, 6, 97),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  backgroundColor: Colors.blue,
                ),
              ),

              const SizedBox(height: 10),

              // Create the student badge.
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 19,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school,
                      size: 18,
                      color: Colors.white,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Student',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Display three reusable Block widgets.
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.green,
                      ),
                    ),
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.blue,
                      ),
                    ),
                    Expanded(
                      child: Block(
                        photo,
                        'random image',
                        colours: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}