import 'package:flutter/material.dart';
import '../widgets/progress_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double progress = 0.0;
  String status = "Ubuntu Not Installed";
  
Future<void> startFakeInstall() async {
  setState(() {
    status = "Installing...";
    progress = 0;
  });

  for (int i = 1; i <= 100; i++) {
    await Future.delayed(const Duration(milliseconds: 50));

    setState(() {
      progress = i / 100;
    });
  }

  setState(() {
    status = "Ubuntu Installed";
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meech Linux"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.computer),
                title: const Text("Ubuntu Status"),
                subtitle: Text(status),
              ),
            ),

            const SizedBox(height: 20),

            ProgressCard(
              progress: progress,
              title: "Installation Progress",
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: startFakeInstall,
                icon: const Icon(Icons.download),
                label: const Text("Install Ubuntu"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
                label: const Text("Start Ubuntu"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.desktop_windows),
                label: const Text("Start Desktop"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.stop),
                label: const Text("Stop Ubuntu"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}