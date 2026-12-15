// Adapted from Kyle Boudville's SSW3301 lab, commit 639c074.
import 'package:flutter/material.dart';

void main() {
  runApp(const Nameanything());
}

// The profile is static, so it does not need a StatefulWidget.
class Nameanything extends StatelessWidget {
  const Nameanything({super.key});

  static const name = 'Zeng LiXin';
  static const photo = 'assets/images/stailvell.webp';

  void doSomething(String name) {
    debugPrint('Hello $name');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: 'Print greeting',
            onPressed: () => doSomething(name),
            icon: const Icon(Icons.admin_panel_settings),
          ),
          centerTitle: true,
          title: const Text('My first App'),
        ),
        // Allow scrolling on short screens.
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(14, 40, 14, 24),
          child: Column(
            children: [
              // Clip a square photo into a circle.
              ClipOval(
                child: Image.asset(photo, width: 200, height: 200, fit: BoxFit.cover),
              ),
              const SizedBox(height: 30),
              const Text(name, style: TextStyle(
                color: Color(0xFF060661),
                fontSize: 28,
                fontWeight: FontWeight.bold,
                backgroundColor: Colors.blue,
              )),
              const SizedBox(height: 10),
              // Keep the badge just wide enough for its icon and text.
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 18, color: Colors.white),
                    SizedBox(width: 10),
                    Text('Student', style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold,
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Each card gets an equal share of the available width.
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      color: Colors.yellowAccent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(photo, width: 30),
                          const SizedBox(height: 10),
                          const Text('random Text'),
                          const SizedBox(height: 10),
                          const Text('Another random Text'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      color: Colors.yellowAccent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(photo, width: 30),
                          const SizedBox(height: 10),
                          const Text('random Text'),
                          const SizedBox(height: 10),
                          const Text('Another random Text'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      color: Colors.yellowAccent,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(photo, width: 30),
                          const SizedBox(height: 10),
                          const Text('random Text'),
                          const SizedBox(height: 10),
                          const Text('Another random Text'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
