import 'package:flutter/material.dart';
import 'motion_tracker.dart';
import 'explorer_tool.dart';
import 'light_meter.dart';

void main() => runApp(const MaterialApp(home: MainMenu(), debugShowCheckedModeBanner: false));

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bài Tập Chương 20 - Cảm Biến")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _menuItem(context, "Bài 1: Máy Đo Chuyển Động", const MotionTracker(), Icons.vibration),
          _menuItem(context, "Bài 2: La Bàn & GPS", const ExplorerTool(), Icons.explore),
          _menuItem(context, "Bài 3: Đo Ánh Sáng", const LightMeter(), Icons.lightbulb),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, String title, Widget page, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
      ),
    );
  }
}