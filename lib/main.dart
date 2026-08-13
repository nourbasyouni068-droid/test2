import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'سبحة',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF8FC),
        useMaterial3: true,
      ),
      home: const TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  // 4 independent integer variables for each Tasbeeh counter
  int subhanAllahCount = 0;
  int alhamdulillahCount = 0;
  int laIlahaIllallahCount = 0;
  int allahuAkbarCount = 0;

  // Independent increment functions using setState
  void incrementSubhanAllah() {
    setState(() {
      subhanAllahCount++;
    });
  }

  void incrementAlhamdulillah() {
    setState(() {
      alhamdulillahCount++;
    });
  }

  void incrementLaIlahaIllallah() {
    setState(() {
      laIlahaIllallahCount++;
    });
  }

  void incrementAllahuAkbar() {
    setState(() {
      allahuAkbarCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF7E52A0),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'سبحة',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF22162E),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            // Section 1: سبحان الله
            _buildCounterSection(
              title: 'سبحان الله',
              count: subhanAllahCount,
              onIncrement: incrementSubhanAllah,
            ),
            const Divider(height: 32, thickness: 1, color: Color(0xFFE5E0EB)),

            // Section 2: الحمدلله
            _buildCounterSection(
              title: 'الحمدلله',
              count: alhamdulillahCount,
              onIncrement: incrementAlhamdulillah,
            ),
            const Divider(height: 32, thickness: 1, color: Color(0xFFE5E0EB)),

            // Section 3: لا إله إلا الله
            _buildCounterSection(
              title: 'لا إله إلا الله',
              count: laIlahaIllallahCount,
              onIncrement: incrementLaIlahaIllallah,
            ),
            const Divider(height: 32, thickness: 1, color: Color(0xFFE5E0EB)),

            // Section 4: الله أكبر
            _buildCounterSection(
              title: 'الله أكبر',
              count: allahuAkbarCount,
              onIncrement: incrementAllahuAkbar,
            ),
          ],
        ),
      ),
    );
  }

  // Reusable helper method to build each counter section
  Widget _buildCounterSection({
    required String title,
    required int count,
    required VoidCallback onIncrement,
  }) {
    return Column(
      children: [
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF222222),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '$count',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: onIncrement,
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(
                color: Color(0xFF5C476E),
                width: 1.2,
              ),
              shape: const StadiumBorder(),
            ),
            child: const Text(
              '+1',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6A3E92),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
