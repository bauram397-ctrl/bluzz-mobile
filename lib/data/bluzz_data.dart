
class OrganizationTabletPage extends StatefulWidget {
  const OrganizationTabletPage({super.key});

  @override
  State<OrganizationTabletPage> createState() =>
      _OrganizationTabletPageState();
}

class _OrganizationTabletPageState
    extends State<OrganizationTabletPage> {
  String organization = 'ФСБ';
  String section = 'Главная';
  bool disguiseEnabled = false;
  bool maskEnabled = false;

  final List<String> organizations = [
    'ВЧ', 'ВП', 'ГИБДД', 'МВД', 'ФСНГ',
    'ФСБ', 'Правительство', 'СМИ', 'Больница', 'МЧС'
  ];

  final List<String> sections = [
    'Главная',
    'Состав и ранги',
    'Подразделения',
    'Розыск и паспорт',
    'Поиск автомобилей',
    'Штрафы',
    'Склад и раздевалка',
    'Служебный транспорт',
    'Зарплата',
    'Рапорты',
    'GPS организации',
    'Чат организации',
    'Маскировка ФСБ',
  ];

  final List<String> ranks = [
    'Стажёр',
    'Младший сотрудник',
    'Сотрудник',
    'Старший сотрудник',
    'Капрал',
    'Сержант',
    'Старший сержант',
    'Лейтенант',
    'Заместитель руководителя',
    'Руководитель',
  ];

  final List<String> departments = [
    'Патрульная служба',
    'Кадровый отдел',
    'Отдел расследований',
    'Специальный отдел',
    'Учебный отдел',
  ];

  Widget item(String title, String subtitle, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }

  Widget pageContent() {
    switch (section) {
      case 'Состав и ранги':
        return Column(
          children: List.generate(10, (i) {
            return item(
              'Ранг ${i + 1}: ${ranks[i]}',
              'Уровень доступа: ${i + 1}',
              Icons.person,
            );
          }),
        );

      case 'Подразделения':
        return Column(
          children: departments.map((name) =>
            item(name, 'Подразделение организации', Icons.groups)
          ).toList(),
        );

      case 'Розыск и паспорт':
        return Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Имя или ID игрока',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Демонстрационный поиск')),
                );
              },
              child: const Text('Найти игрока'),
            ),
          ],
        );

      case 'Поиск автомобилей':
        return const TextField(
          decoration: InputDecoration(
            labelText: 'Номер автомобиля',
            border: OutlineInputBorder(),
          ),
        );

      case 'Штрафы':
        return Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'ID игрока',
                border: OutlineInputBorder(),
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Сумма штрафа',
                border: OutlineInputBorder(),
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Выписать штраф (демо)'),
            ),
          ],
        );

      case 'Склад и раздевалка':
        return Column(
          children: [
            item('Форма организации', 'Комплекты формы', Icons.checkroom),
            item('Склад', 'Игровые предметы', Icons.inventory),
            item('Выдать форму', 'Демонстрационная функция', Icons.add_box),
          ],
        );

      case 'Служебный транспорт':
        return Column(
          children: [
            item('BMW M5 F90', 'Служебный автомобиль МВД / ГИБДД', Icons.directions_car),
            item('Служебный автомобиль', 'Доступ зависит от ранга', Icons.car_rental),
            item('Гараж организации', '10 мест транспорта (план)', Icons.garage),
          ],
        );

      case 'Зарплата':
        return Column(
          children: [
            item('Ранги 1–2', '2 000 ₽ за игровой час', Icons.payments),
            item('Ранги 3–4', '5 000 ₽ за игровой час', Icons.payments),
            item('Ранги 5–6', '10 000 ₽ за игровой час', Icons.payments),
            item('Ранги 7–8', '25 000 ₽ за игровой час', Icons.payments),
            item('Ранги 9–10', '50 000 ₽ за игровой час', Icons.payments),
          ],
        );

      case 'Рапорты':
        return Column(
          children: [
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Текст рапорта',
                border: OutlineInputBorder(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Рапорт создан (демо)')),
                );
              },
              child: const Text('Отправить рапорт'),
            ),
          ],
        );

      case 'GPS организации':
        return Column(
          children: [
            item('Штаб организации', 'Точка на игровой карте', Icons.location_on),
            item('Гараж', 'Точка служебного транспорта', Icons.garage),
            item('Склад', 'Точка получения предметов', Icons.inventory),
          ],
        );

      case 'Чат организации':
        return const TextField(
          decoration: InputDecoration(
            labelText: 'Сообщение в чат',
            border: OutlineInputBorder(),
          ),
        );

      case 'Маскировка ФСБ':
        return Column(
          children: [
            SwitchListTile(
              title: const Text('Включить маскировку'),
              value: disguiseEnabled,
              onChanged: (v) => setState(() => disguiseEnabled = v),
            ),
            SwitchListTile(
              title: const Text('Маска'),
              value: maskEnabled,
              onChanged: (v) => setState(() => maskEnabled = v),
            ),
            item(
              'Гражданская одежда',
              'Внешний вид персонажа (демо)',
              Icons.checkroom,
            ),
            item(
              'Гражданский автомобиль',
              'Транспорт для игрового режима (демо)',
              Icons.directions_car,
            ),
          ],
        );

      default:
        return Column(
          children: [
            item('Организация: $organization', 'Планшет управления', Icons.shield),
            item('Сотрудники', 'Состав и звания', Icons.people),
            item('Служебные функции', 'Управление организацией', Icons.settings),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BLUZZ • Планшет'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<String>(
              value: organization,
              decoration: const InputDecoration(
                labelText: 'Организация',
                border: OutlineInputBorder(),
              ),
              items: organizations.map((org) {
                return DropdownMenuItem(
                  value: org,
                  child: Text(org),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => organization = value);
                }
              },
            ),
          ),
          SizedBox(
            height: 55,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: sections.map((name) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(name),
                    selected: section == name,
                    onSelected: (_) => setState(() => section = name),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Text(
                  section,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                pageContent(),
                const SizedBox(height: 20),
                const Text(
                  'BLUZZ RP • Демонстрационный режим',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
