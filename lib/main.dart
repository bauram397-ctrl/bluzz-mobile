import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  final titles = ['Главная', 'BLUZZ RP', 'BLUZZ CHAT', 'Магазин', 'Профиль', 'Системы'];
  final icons = [Icons.home, Icons.map, Icons.chat, Icons.store, Icons.person, Icons.admin_panel_settings];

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

  String selectedOutfit = 'Повседневная одежда';
  String selectedVehicle = 'Чёрный служебный седан';
  bool disguiseEnabled = false;

  Widget _buildRpPage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.shield_moon, size: 64, color: Color(0xFF00D887)),
          const SizedBox(height: 12),
          const Text('BLUZZ RP',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Системы и возможности организации',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 22),
          Card(
            color: const Color(0xFF10251A),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.visibility_off, color: Color(0xFF00D887)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text('МАСКИРОВКА ФСБ',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Выберите гражданский образ и транспорт для игрового персонажа.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 18),
                  const Text('Одежда',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: selectedOutfit,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      filled: true,
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Повседневная одежда',
                          child: Text('Повседневная одежда')),
                      DropdownMenuItem(
                          value: 'Деловой костюм',
                          child: Text('Деловой костюм')),
                      DropdownMenuItem(
                          value: 'Спортивная одежда',
                          child: Text('Спортивная одежда')),
                      DropdownMenuItem(
                          value: 'Гражданская куртка',
                          child: Text('Гражданская куртка')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => selectedOutfit = value);
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  const Text('Гражданский транспорт',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: selectedVehicle,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      filled: true,
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Чёрный служебный седан',
                          child: Text('Чёрный служебный седан')),
                      DropdownMenuItem(
                          value: 'Гражданский внедорожник',
                          child: Text('Гражданский внедорожник')),
                      DropdownMenuItem(
                          value: 'Неприметный хэтчбек',
                          child: Text('Неприметный хэтчбек')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => selectedVehicle = value);
                      }
                    },
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() => disguiseEnabled = true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Маскировка включена (демо-режим).'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check),
                      label: const Text('ВКЛЮЧИТЬ МАСКИРОВКУ'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C878),
                        foregroundColor: const Color(0xFF04110A),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: disguiseEnabled
                        ? () {
                            setState(() => disguiseEnabled = false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Маскировка снята (демо-режим).'),
                              ),
                            );
                          }
                        : null,
                    icon: const Icon(Icons.visibility),
                    label: const Text('СНЯТЬ МАСКИРОВКУ'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    disguiseEnabled
                        ? 'Статус: маскировка включена'
                        : 'Статус: обычный внешний вид',
                    style: TextStyle(
                      color: disguiseEnabled
                          ? const Color(0xFF70C99B)
                          : Colors.white60,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Команды сервера: /mask — открыть меню, /unmask — снять маскировку.',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Демо-интерфейс: проверка принадлежности к ФСБ, смена 3D-модели персонажа и транспорта заработают после подключения игрового сервера.',
            style: TextStyle(color: Colors.white54, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      );


  void _openOrganizationTablet() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          backgroundColor: const Color(0xFF07110C),
          appBar: AppBar(
            title: const Text('ПЛАНШЕТ ОРГАНИЗАЦИИ'),
            backgroundColor: const Color(0xFF0D2117),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                color: const Color(0xFF10251A),
                child: const ListTile(
                  leading: Icon(Icons.badge, color: Color(0xFF00D887), size: 34),
                  title: Text('Служебный планшет BLUZZ'),
                  subtitle: Text('Демо-интерфейс игровых организаций'),
                ),
              ),
              const SizedBox(height: 12),
              _tabletTile(context, Icons.groups, 'Состав и ранги',
                  '10 рангов в каждой организации'),
              _tabletTile(context, Icons.account_tree, 'Подразделения',
                  'Отделы и участники подразделений'),
              _tabletTile(context, Icons.person_search, 'Розыск и паспорт',
                  'Поиск игровых персонажей и розыск'),
              _tabletTile(context, Icons.directions_car, 'Поиск автомобилей',
                  'Поиск транспорта по игровому номеру'),
              _tabletTile(context, Icons.receipt_long, 'Штрафы',
                  'Игровые штрафы и история оплат'),
              _tabletTile(context, Icons.inventory_2, 'Склад и раздевалка',
                  'Имущество и 10 комплектов формы по рангам'),
              _tabletTile(context, Icons.garage, 'Служебный транспорт',
                  '10 автомобилей для каждой организации'),
              _tabletTile(context, Icons.payments, 'Зарплата',
                  'Начисления по рангу за игровой час'),
              _tabletTile(context, Icons.description, 'Рапорты',
                  'Подача и просмотр рапортов'),
              _tabletTile(context, Icons.map, 'GPS организации',
                  'Здание, гараж и подразделения на карте'),
              _tabletTile(context, Icons.forum, 'Чат организации',
                  'Отдельная связь для сотрудников'),
              _tabletTile(context, Icons.visibility_off, 'Маскировка ФСБ',
                  'Гражданская одежда и транспорт'),
              const SizedBox(height: 12),
              const Text(
                'Важно: это демонстрационный интерфейс. Реальные базы розыска, штрафов, '
                'проверки паспорта, права по рангам, 3D-здания, машины, формы, карта '
                'и мультиплеер заработают после создания игрового сервера.',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabletTile(
      BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      color: const Color(0xFF10251A),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF00D887)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showTabletInfo(context, title),
      ),
    );
  }

  void _showTabletInfo(BuildContext context, String title) {
    final details = <String, String>{
      'Состав и ранги': 'ВЧ, ВП, ГИБДД, МВД, ФСНГ, ФСБ, Правительство, СМИ, Больница и МЧС. В каждой организации предусмотрено 10 рангов.',
      'Подразделения': 'ВЧ: пехота, разведка, танковое подразделение, авиация. ВП: патруль, комендатура, конвой. ГИБДД: ДПС, дорожный патруль, спецрота, экзаменационный отдел. МВД: ППС, ОМОН, уголовный розыск, следственный отдел. ФСНГ: охрана объектов, патруль, спецподразделение, кинологи. ФСБ: оперативный, аналитический, охрана, киберотдел. Правительство: администрация, юридический, финансовый, пресс-служба. СМИ: новости, ТВ, радио, фоторепортёры. Больница: терапия, хирургия, реанимация, скорая. МЧС: пожарные, спасатели, медицинская служба, авиация.',
      'Розыск и паспорт': 'Демо-раздел для игровых персонажей BLUZZ RP. Не подключён к реальным государственным базам.',
      'Поиск автомобилей': 'Демо-поиск транспорта по игровому номеру и владельцу.',
      'Штрафы': 'Демо-журнал игровых штрафов. Выдача штрафов будет доступна после подключения сервера и прав.',
      'Склад и раздевалка': 'Для каждой организации предусмотрены склад и 10 комплектов формы — по одному образу/набору отличительных знаков на каждый ранг.',
      'Служебный транспорт': 'План автопарка: 10 машин для каждой организации. Для МВД и ГИБДД предусмотрена BMW M5 F90 в фирменной ливрее. Для МВД надпись: «МВД ПО BLUZZ».',
      'Зарплата': 'За игровой час: ранги 1–2 — 2 000 ₽; 3–4 — 5 000 ₽; 5–6 — 10 000 ₽; 7–8 — 25 000 ₽; 9–10 — 50 000 ₽.',
      'Рапорты': 'Демо-раздел для подачи рапортов начальству.',
      'GPS организации': 'На будущей 3D-карте у каждой организации будет собственное здание, гараж и места подразделений.',
      'Чат организации': 'Отдельный внутриигровой чат организации и подразделения.',
      'Маскировка ФСБ': 'Для ФСБ: гражданская одежда и неприметный транспорт. Команды: /mask — открыть меню, /unmask — снять маскировку.',
    };
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF10251A),
        title: Text(title),
        content: Text(details[title] ?? 'Раздел предусмотрен в проекте.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }


  Widget _buildHomePage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(Icons.sports_esports,
              size: 72, color: Color(0xFF00D887)),
          const SizedBox(height: 12),
          const Text('BLUZZ MOBILE',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Добро пожаловать в BLUZZ RP!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 22),
          Card(
            color: const Color(0xFF10251A),
            child: const ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xFF00C878),
                child: Icon(Icons.person, color: Colors.black),
              ),
              title: Text('Игрок BLUZZ'),
              subtitle: Text('Уровень 1'),
              trailing: Text('0 BC',
                  style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: const Color(0xFF10251A),
            child: ListTile(
              leading: const Icon(Icons.public, color: Color(0xFF00D887)),
              title: const Text('BLUZZ TEST'),
              subtitle: const Text('Тестовый сервер · готовится к открытию'),
              trailing: const Icon(Icons.circle,
                  color: Colors.orange, size: 12),
              onTap: _joinServer,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 56,
            child: ElevatedButton.icon(
              onPressed: _joinServer,
              icon: const Icon(Icons.play_arrow),
              label: const Text('ЗАЙТИ НА СЕРВЕР'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C878),
                foregroundColor: const Color(0xFF04110A),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: const Color(0xFF10251A),
            child: const ListTile(
              leading: Icon(Icons.smart_toy, color: Color(0xFF00D887)),
              title: Text('BLUZZ AI'),
              subtitle: Text('Открой вкладку BLUZZ CHAT для общения'),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Игровой сервер, профиль, монеты и онлайн-функции пока работают как демонстрационный интерфейс.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      );

  Widget _buildProfilePage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 30),
          const CircleAvatar(
            radius: 42,
            backgroundColor: Color(0xFF00C878),
            child: Icon(Icons.person, size: 48, color: Colors.black),
          ),
          const SizedBox(height: 16),
          Text(widget.playerNickname,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Уровень: 1 · BLUZZ COIN: 0 BC',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 24),
          const Card(
            color: Color(0xFF10251A),
            child: ListTile(
              leading: Icon(Icons.save, color: Color(0xFF00D887)),
              title: Text('Профиль сохранён на устройстве'),
              subtitle: Text('Никнейм останется после перезапуска приложения.'),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('bluzz_nickname');
              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const BluzzAuthPage()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Выйти из профиля'),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text(
            'BLUZZ MOBILE',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
          backgroundColor: const Color(0xFF0D2117),
          actions: [
            IconButton(
              tooltip: 'Планшет организации',
              onPressed: _openOrganizationTablet,
              icon: const Icon(Icons.tablet_mac, color: Color(0xFF00D887)),
            ),
          ],
        ),
        body: selected == 1
            ? _buildRpPage()
            : selected == 2
                ? const BluzzAIPage()
                : selected == 3
                    ? const BluzzShopPage()
                    : selected == 4
                        ? _buildProfilePage()
                        : selected == 5
      cons.person_search, 'Розыск и паспорт',
                  'Поиск игровых персонажей и розыск'),
              _tabletTile(context, Icons.directions_car, 'Поиск автомобилей',
                  'Поиск транспорта по игровому номеру'),
              _tabletTile(context, Icons.receipt_long, 'Штрафы',
                  'Игровые штрафы и история оплат'),
              _tabletTile(context, Icons.inventory_2, 'Склад и раздевалка',
                  'Имущество и 10 комплектов формы по рангам'),
              _tabletTile(context, Icons.garage, 'Служебный транспорт',
                  '10 автомобилей для каждой организации'),
              _tabletTile(context, Icons.payments, 'Зарплата',
                  'Начисления по рангу за игровой час'),
              _tabletTile(context, Icons.description, 'Рапорты',
                  'Подача и просмотр рапортов'),
              _tabletTile(context, Icons.map, 'GPS организации',
                  'Здание, гараж и подразделения на карте'),
              _tabletTile(context, Icons.forum, 'Чат организации',
                  'Отдельная связь для сотрудников'),
              _tabletTile(context, Icons.visibility_off, 'Маскировка ФСБ',
                  'Гражданская одежда и транспорт'),
              const SizedBox(height: 12),
              const Text(
                'Важно: это демонстрационный интерфейс. Реальные базы розыска, штрафов, '
                'проверки паспорта, права по рангам, 3D-здания, машины, формы, карта '
                'и мультиплеер заработают после создания игрового сервера.',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabletTile(
      BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      color: const Color(0xFF10251A),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF00D887)),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _showTabletInfo(context, title),
      ),
    );
  }

  void _showTabletInfo(BuildContext context, String title) {
    final details = <String, String>{
      'Состав и ранги': 'ВЧ, ВП, ГИБДД, МВД, ФСНГ, ФСБ, Правительство, СМИ, Больница и МЧС. В каждой организации предусмотрено 10 рангов.',
      'Подразделения': 'ВЧ: пехота, разведка, танковое подразделение, авиация. ВП: патруль, комендатура, конвой. ГИБДД: ДПС, дорожный патруль, спецрота, экзаменационный отдел. МВД: ППС, ОМОН, уголовный розыск, следственный отдел. ФСНГ: охрана объектов, патруль, спецподразделение, кинологи. ФСБ: оперативный, аналитический, охрана, киберотдел. Правительство: администрация, юридический, финансовый, пресс-служба. СМИ: новости, ТВ, радио, фоторепортёры. Больница: терапия, хирургия, реанимация, скорая. МЧС: пожарные, спасатели, медицинская служба, авиация.',
      'Розыск и паспорт': 'Демо-раздел для игровых персонажей BLUZZ RP. Не подключён к реальным государственным базам.',
      'Поиск автомобилей': 'Демо-поиск транспорта по игровому номеру и владельцу.',
      'Штрафы': 'Демо-журнал игровых штрафов. Выдача штрафов будет доступна после подключения сервера и прав.',
      'Склад и раздевалка': 'Для каждой организации предусмотрены склад и 10 комплектов формы — по одному образу/набору отличительных знаков на каждый ранг.',
      'Служебный транспорт': 'План автопарка: 10 машин для каждой организации. Для МВД и ГИБДД предусмотрена BMW M5 F90 в фирменной ливрее. Для МВД надпись: «МВД ПО BLUZZ».',
      'Зарплата': 'За игровой час: ранги 1–2 — 2 000 ₽; 3–4 — 5 000 ₽; 5–6 — 10 000 ₽; 7–8 — 25 000 ₽; 9–10 — 50 000 ₽.',
      'Рапорты': 'Демо-раздел для подачи рапортов начальству.',
      'GPS организации': 'На будущей 3D-карте у каждой организации будет собственное здание, гараж и места подразделений.',
      'Чат организации': 'Отдельный внутриигровой чат организации и подразделения.',
      'Маскировка ФСБ': 'Для ФСБ: гражданская одежда и неприметный транспорт. Команды: /mask — открыть меню, /unmask — снять маскировку.',
    };
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF10251A),
        title: Text(title),
        content: Text(details[title] ?? 'Раздел предусмотрен в проекте.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Закрыть'),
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
          actions: [
            IconButton(
              tooltip: 'Планшет организации',
              onPressed: _openOrganizationTablet,
              icon: const Icon(Icons.tablet_mac, color: Color(0xFF00D887)),
            ),
          ],
        ),
        body: selected == 1
            ? _buildRpPage()
            : Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.sports_esports,
                          size: 82, color: Color(0xFF00D887)),
                      const SizedBox(height: 20),
                      Text(titles[selected],
                          style: const TextStyle(
                              fontSize: 28, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      const Text('Добро пожаловать в BLUZZ RP!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70)),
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
                                  borderRadius: BorderRadius.circular(16)),
                              textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.7),
                            ),
                            child: const Text('ЗАЙТИ НА СЕРВЕР'),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text('СЕРВЕР ГОТОВИТСЯ К ОТКРЫТИЮ',
                            style: TextStyle(
                                color: Color(0xFF70C99B),
                                fontSize: 11,
                                letterSpacing: 1.2)),
                      ],
                    ],
                  ),
                ),
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (index) => setState(() => selected = index),
          destinations: [
            for (int i = 0; i < titles.length; i++)
              NavigationDestination(icon: Icon(icons[i]), label: titles[i]),
          ],
        ),
      );
}
