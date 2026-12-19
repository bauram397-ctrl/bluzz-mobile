
import 'package:flutter/material.dart';

void main() => runApp(const BluzzApp());

class BluzzApp extends StatelessWidget {
  const BluzzApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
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

class BluzzHome extends StatefulWidget {
  const BluzzHome({super.key});

  @override
  State<BluzzHome> createState() => _BluzzHomeState();
}

class _BluzzHomeState extends State<BluzzHome> {
  int selected = 0;

  final titles = ['Главная', 'BLUZZ RP', 'BLUZZ CHAT', 'Профиль'];
  final icons = [Icons.home, Icons.map, Icons.chat, Icons.person];

  void _joinServer() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF10251A),
        title: const Text('BLUZZ RP'),
        content: const Text(
          'Игровой сервер скоро откроется. Сейчас идёт разработка мира и подключения.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Понятно'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'BLUZZ MOBILE',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
          backgroundColor: const Color(0xFF0D2117),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.sports_esports,
                    size: 82, color: Color(0xFF00D887)),
                const SizedBox(height: 20),
                Text(
                  titles[selected],
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Добро пожаловать в BLUZZ RP!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                if (selected == 0) ...[
                  const SizedBox(height: 34),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: _joinServer,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C878),
                        foregroundColor: const Color(0xFF04110A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.7,
                        ),
                      ),
                      child: const Text('ЗАЙТИ НА СЕРВЕР'),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'СЕРВЕР ГОТОВИТСЯ К ОТКРЫТИЮ',
                    style: TextStyle(
                      color: Color(0xFF70C99B),
                      fontSize: 11,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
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
