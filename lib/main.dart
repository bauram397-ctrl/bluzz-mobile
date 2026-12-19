
import 'package:flutter/material.dart';

void main() {
  runApp(const BluzzApp());
}

class BluzzApp extends StatelessWidget {
  const BluzzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLUZZ MOBILE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF07110C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00C878),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const BluzzHome(),
    );
  }
}

class BluzzHome extends StatefulWidget {
  const BluzzHome({super.key});

  @override
  State<BluzzHome> createState() => _BluzzHomeState();
}

class _BluzzHomeState extends State<BluzzHome> {
  int selected = 0;

  final titles = ['Главная', 'BLUZZ RP', 'BLUZZ CHAT', 'Профиль'];
  final icons = [
    Icons.home,
    Icons.map,
    Icons.chat,
    Icons.person
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BLUZZ MOBILE',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0D2117),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.sports_esports,
                size: 85,
                color: Color(0xFF00D887),
              ),
              const SizedBox(height: 25),
              Text(
                titles[selected],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Добро пожаловать в BLUZZ RP!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (index) {
          setState(() => selected = index);
        },
        destinations: [
          for (int i = 0; i < titles.length; i++)
            NavigationDestination(
              icon: Icon(icons[i]),
              label: titles[i],
            ),
        ],
      ),
    );
  }
}
