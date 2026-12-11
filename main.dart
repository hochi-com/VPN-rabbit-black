import 'package:flutter/material.dart';

void main() => runApp(const BlackRabbitApp());

const rabbitGreen = Color(0xFF20D68B);
const pageBlack = Color(0xFF080B0D);
const panel = Color(0xFF141A1D);

class BlackRabbitApp extends StatelessWidget {
  const BlackRabbitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'black rabbit VPN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: pageBlack,
        colorScheme: ColorScheme.fromSeed(
          seedColor: rabbitGreen,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: pageBlack,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  bool connected = false;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(connected: connected, onToggle: () => setState(() => connected = !connected)),
      const ServersPage(),
      const PlansPage(),
      const ProfilePage(),
      const AdminPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text.rich(TextSpan(children: [
          TextSpan(text: 'black rabbit ', style: TextStyle(fontWeight: FontWeight.w800, fontStyle: FontStyle.italic)),
          TextSpan(text: 'VPN', style: TextStyle(fontWeight: FontWeight.w400, letterSpacing: 2, color: rabbitGreen)),
        ])),
        actions: [IconButton(onPressed: () => setState(() => tab = 4), icon: const Icon(Icons.admin_panel_settings_outlined, color: rabbitGreen), tooltip: 'Демо админ-панель')],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        selectedIndex: tab > 3 ? 0 : tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Главная'),
          NavigationDestination(icon: Icon(Icons.public), label: 'Серверы'),
          NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), label: 'Тарифы'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Профиль'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool connected;
  final VoidCallback onToggle;
  const HomePage({super.key, required this.connected, required this.onToggle});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SizedBox(height: 12),
      const Icon(Icons.cruelty_free, size: 78, color: rabbitGreen),
      const SizedBox(height: 8),
      const Center(child: Text('black rabbit VPN', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic, letterSpacing: 1))),
      const Center(child: Text('ТВОЯ ПРИВАТНОСТЬ. ТВОИ ПРАВИЛА.', style: TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1.5))),
      const SizedBox(height: 34),
      Center(child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(100),
        child: Container(
          width: 178, height: 178,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: rabbitGreen, width: 3), boxShadow: [BoxShadow(color: rabbitGreen.withOpacity(.18), blurRadius: 28)]),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.power_settings_new, size: 62, color: connected ? rabbitGreen : Colors.white70),
            const SizedBox(height: 8),
            Text(connected ? 'ПОДКЛЮЧЕНО' : 'ПОДКЛЮЧИТЬСЯ', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ]),
        ),
      )),
      const SizedBox(height: 26),
      InfoTile(icon: Icons.shield_outlined, title: connected ? 'Статус: демо-подключение' : 'Защита не активна', subtitle: 'Реальный VPN-туннель ещё не подключён'),
      const InfoTile(icon: Icons.public, title: 'Автоматический выбор', subtitle: 'Сервер не выбран'),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: rabbitGreen.withOpacity(.45))),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('🎁  ПЕРВЫЕ 3 ДНЯ БЕСПЛАТНО', style: TextStyle(color: rabbitGreen, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('После пробного периода доступ остановится. Автоматического списания нет.'),
        ]),
      ),
      const SizedBox(height: 12),
      const Text('Важно: кнопка подключения сейчас демонстрационная и не меняет сетевое соединение.', style: TextStyle(color: Colors.white38, fontSize: 11)),
    ],
  );
}

class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const InfoTile({super.key, required this.icon, required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14)),
    child: Row(children: [Icon(icon, color: rabbitGreen), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12))]))]),
  );
}

class ServersPage extends StatelessWidget {
  const ServersPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Выбор сервера', children: [
    InfoTile(icon: Icons.flag, title: 'Германия', subtitle: 'Планируемый сервер · недоступен в демо'),
    InfoTile(icon: Icons.flag, title: 'Франция', subtitle: 'Планируемый сервер · недоступен в демо'),
    InfoTile(icon: Icons.flag, title: 'Нидерланды', subtitle: 'Планируемый сервер · недоступен в демо'),
  ]);
}

class PlansPage extends StatelessWidget {
  const PlansPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Подписка', children: [
    PlanTile(name: 'Первые 3 дня', price: '0 ₽', note: 'Пробный доступ для новых пользователей'),
    PlanTile(name: '7 дней', price: '150 ₽', note: 'Разовая покупка'),
    PlanTile(name: '1 месяц', price: '600 ₽', note: 'Разовая покупка'),
    PlanTile(name: '1 год', price: '3 500 ₽', note: 'Разовая покупка'),
    Padding(padding: EdgeInsets.all(8), child: Text('После пробного периода VPN отключается. Автоматического списания нет. Оплата пока не подключена.', style: TextStyle(color: Colors.white54, fontSize: 12))),
  ]);
}

class PlanTile extends StatelessWidget {
  final String name, price, note;
  const PlanTile({super.key, required this.name, required this.price, required this.note});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15), border: Border.all(color: rabbitGreen.withOpacity(.25))),
    child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(note, style: const TextStyle(color: Colors.white54, fontSize: 11))])), Text(price, style: const TextStyle(color: rabbitGreen, fontSize: 20, fontWeight: FontWeight.bold))]),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Профиль', children: [
    InfoTile(icon: Icons.account_circle_outlined, title: 'Гость', subtitle: 'Регистрация и вход будут добавлены'),
    InfoTile(icon: Icons.verified_user_outlined, title: 'Безопасность', subtitle: 'Настройки аккаунта появятся после подключения backend'),
  ]);
}

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});
  @override
  Widget build(BuildContext context) => const SimplePage(title: 'Панель владельца · макет', children: [
    Text('OWNER', style: TextStyle(color: rabbitGreen, fontWeight: FontWeight.w900, letterSpacing: 3)),
    Text('Это демонстрационный экран. Сейчас он не защищён авторизацией и не должен использоваться для управления реальными пользователями. В рабочей версии сервер будет проверять роль владельца при каждом запросе.', style: TextStyle(color: Colors.white60)),
    InfoTile(icon: Icons.people_outline, title: 'Пользователи', subtitle: 'Подключим список аккаунтов'),
    InfoTile(icon: Icons.payments_outlined, title: 'Доходы и подписки', subtitle: 'Подключим проверенные платежи'),
    InfoTile(icon: Icons.dns_outlined, title: 'VPN-серверы', subtitle: 'Подключим управление инфраструктурой'),
    InfoTile(icon: Icons.tune, title: 'Тарифы и настройки', subtitle: 'Подключим серверное управление'),
    InfoTile(icon: Icons.security, title: 'Журнал безопасности', subtitle: 'Аудит действий OWNER и 2FA'),
  ]);
}

class SimplePage extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const SimplePage({super.key, required this.title, required this.children});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    const SizedBox(height: 18),
    ...children,
  ]);
}
