import 'package:flutter/material.dart';

class OperatorMainPage extends StatefulWidget {
  const OperatorMainPage({super.key});

  @override
  State<OperatorMainPage> createState() => _OperatorMainPageState();
}

class _OperatorMainPageState extends State<OperatorMainPage> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    Center(child: Text("📍 Operator Dashboard", style: TextStyle(fontSize: 20))),
    Center(child: Text("🛵 Tricycles Management", style: TextStyle(fontSize: 20))),
    Center(child: Text("👤 Operator Profile", style: TextStyle(fontSize: 20))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          /// Dashboard
          InkWell(
            onTap: () => setState(() => _currentIndex = 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.dashboard,
                  color: _currentIndex == 0 ? Colors.blue : Colors.black54,
                ),
                const SizedBox(height: 2),
                Text(
                  "DASHBOARD",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _currentIndex == 0 ? Colors.blue : Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          /// Tricycles
          InkWell(
            onTap: () => setState(() => _currentIndex = 1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.directions_bike,
                  color: _currentIndex == 1 ? Colors.blue : Colors.black54,
                ),
                const SizedBox(height: 2),
                Text(
                  "TRICYCLES",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _currentIndex == 1 ? Colors.blue : Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          /// Profile
          InkWell(
            onTap: () => setState(() => _currentIndex = 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person,
                  color: _currentIndex == 2 ? Colors.blue : Colors.black54,
                ),
                const SizedBox(height: 2),
                Text(
                  "PROFILE",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _currentIndex == 2 ? Colors.blue : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
