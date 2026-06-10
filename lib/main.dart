import 'package:flutter/material.dart';

// main() is the entry point — every Dart program starts here
void main() {
  runApp(const MyApp());
}

// A Widget is a building block of Flutter UI
// StatelessWidget = a widget that never changes
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ───────────────────────────────────────────────────
      // The top bar of every screen
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Flutter Basics',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      // ── Body ─────────────────────────────────────────────────────
      // The main content area of the screen
      backgroundColor: const Color(0xFFF6F5FB),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          // Column stacks widgets top to bottom
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Hero Banner ─────────────────────────────────────────
            // Container lets you control size, color, padding, corners
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Hello, Flutter! 👋',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8), // SizedBox adds empty space
                  Text(
                    'This is your first Flutter app.\nEvery piece of UI is a Widget.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── Section Label ───────────────────────────────────────
            const Text(
              'Basic Widgets',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 12),

            // ── Row Demo Card ───────────────────────────────────────
            // Card gives a white surface with a shadow
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Row  — horizontal layout',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Row places widgets side by side
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _StatBox(label: 'Widgets', value: '3M+'),
                        _StatBox(label: 'Platforms', value: '6'),
                        _StatBox(label: 'Language', value: 'Dart'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Icon + Text List Card ────────────────────────────────
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Icon  &  Text  — inside a Column',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 16),
                    _FeatureRow(
                      icon: Icons.bolt,
                      label: 'Fast native performance',
                    ),
                    _FeatureRow(
                      icon: Icons.palette,
                      label: 'Beautiful custom UI',
                    ),
                    _FeatureRow(
                      icon: Icons.devices,
                      label: 'One code, every platform',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── CircleAvatar Card ───────────────────────────────────
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CircleAvatar  — round containers',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Row of CircleAvatars
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Color(0xFFEDE7F6),
                          child: Icon(Icons.android, color: Colors.deepPurple),
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Color(0xFFE8F5E9),
                          child: Icon(Icons.apple, color: Colors.green),
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Color(0xFFFFF8E1),
                          child: Icon(Icons.web, color: Colors.orange),
                        ),
                        SizedBox(width: 12),
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Color(0xFFE3F2FD),
                          child: Icon(
                            Icons.desktop_windows,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── ElevatedButton Card ─────────────────────────────────
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ElevatedButton  — tappable button',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        // onPressed: null  →  button is disabled (greyed out)
                        // onPressed: () {} →  button is active
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ── Reusable small widgets ────────────────────────────────────────────────────
// Breaking pieces into their own widget class keeps code clean and readable.

// A small stat box used inside the Row demo
class _StatBox extends StatelessWidget {
  final String label;
  final String value;

  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0EDFB),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

// A single icon + text row used in the features list
class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
