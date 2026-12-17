import 'package:flutter/material.dart';

void main() {
  runApp(const GoldStreamApp());
}

const gold = Color(0xFFD8B15A);
const deepBlack = Color(0xFF090909);
const panelBlack = Color(0xFF171717);

class GoldStreamApp extends StatelessWidget {
  const GoldStreamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GOLD STREAM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: deepBlack,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: gold,
          surface: panelBlack,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const AccessGate(),
    );
  }
}

/// Initial UI gate only. Production PIN validation must be performed by a
/// secure backend/device keystore; do not ship a shared PIN in the app.
class AccessGate extends StatefulWidget {
  const AccessGate({super.key});

  @override
  State<AccessGate> createState() => _AccessGateState();
}

class _AccessGateState extends State<AccessGate> {
  int pinLength = 4;
  String enteredPin = '';
  bool unlocked = false;

  void addDigit(String digit) {
    if (enteredPin.length >= pinLength) return;
    setState(() => enteredPin += digit);
    if (enteredPin.length == pinLength) {
      // Demo navigation only: replace with secure server-side PIN validation.
      Future<void>.delayed(const Duration(milliseconds: 180), () {
        if (!mounted) return;
        setState(() => unlocked = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (unlocked) return const HomeShell();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.play_circle_fill, color: gold, size: 72),
                  const SizedBox(height: 14),
                  const Text('GOLD STREAM',
                      style: TextStyle(
                        color: gold,
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                      )),
                  const SizedBox(height: 8),
                  const Text('أدخل رمز الدخول للمتابعة',
                      style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pinLength,
                      (index) => Container(
                        width: 14,
                        height: 14,
                        margin: const EdgeInsets.symmetric(horizontal: 9),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: index < enteredPin.length ? gold : Colors.white24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.7,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      for (final digit in ['1','2','3','4','5','6','7','8','9','⌫','0','مسح'])
                        _KeyButton(
                          label: digit,
                          onTap: () {
                            if (digit == '⌫') {
                              setState(() {
                                if (enteredPin.isNotEmpty) {
                                  enteredPin = enteredPin.substring(0, enteredPin.length - 1);
                                }
                              });
                            } else if (digit == 'مسح') {
                              setState(() => enteredPin = '');
                            } else {
                              addDigit(digit);
                            }
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('واجهة تجريبية — سيتم تفعيل التحقق الآمن عند ربط الخادم',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white.withValues(alpha: .42), fontSize: 11)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _KeyButton extends StatelessWidget {
  const _KeyButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: gold,
          side: BorderSide(color: gold.withValues(alpha: .35)),
          backgroundColor: panelBlack,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selectedTab = 0;
  int unread = 2;

  static const sections = ['الرئيسية', 'مباشر', 'الأفلام', 'المسلسلات', 'المفضلة'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: deepBlack,
        title: const Text('GOLD STREAM',
            style: TextStyle(color: gold, fontWeight: FontWeight.w900, letterSpacing: 2)),
        actions: [
          IconButton(
            tooltip: 'الإشعارات',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NotificationsPage()),
            ).then((_) => setState(() => unread = 0)),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none, color: gold, size: 28),
                if (unread > 0)
                  Positioned(
                    right: -3,
                    top: -3,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: Text('$unread', style: const TextStyle(fontSize: 9, color: Colors.white)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeroBanner(onTap: () {}),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 12),
              child: Text(sections[selectedTab],
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const Text('اكتشف محتوى جديداً', style: TextStyle(color: Colors.white60)),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 172,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _ContentTile(title: 'أفلام مميزة', subtitle: 'مختارات المكتبة', icon: Icons.movie),
                        _ContentTile(title: 'مسلسلات', subtitle: 'تابع حلقاتك', icon: Icons.live_tv),
                        _ContentTile(title: 'البث المباشر', subtitle: 'قنواتك المفضلة', icon: Icons.satellite_alt),
                        _ContentTile(title: 'تابع المشاهدة', subtitle: 'أكمل من حيث توقفت', icon: Icons.play_circle),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('أضيف حديثاً', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  const _EmptyState(
                    icon: Icons.video_library_outlined,
                    title: 'مكتبتك بانتظار المحتوى',
                    message: 'ستظهر هنا الأفلام والمسلسلات والقنوات المرخصة بعد ربط كتالوج المحتوى.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panelBlack,
        indicatorColor: gold.withValues(alpha: .18),
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.live_tv_outlined), label: 'مباشر'),
          NavigationDestination(icon: Icon(Icons.movie_outlined), label: 'أفلام'),
          NavigationDestination(icon: Icon(Icons.tv_outlined), label: 'مسلسلات'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'المفضلة'),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            height: 176,
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF3C2D12), Color(0xFF17130B), Color(0xFF111111)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: gold.withValues(alpha: .4)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('عالم من الترفيه', style: TextStyle(color: gold, fontSize: 25, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Text('أفلام ومسلسلات وبث مباشر في مكان واحد',
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                SizedBox(height: 16),
                Row(children: [Icon(Icons.play_arrow, color: gold), Text('  استكشف المكتبة', style: TextStyle(color: gold, fontWeight: FontWeight.bold))]),
              ],
            ),
          ),
        ),
      );
}

class _ContentTile extends StatelessWidget {
  const _ContentTile({required this.title, required this.subtitle, required this.icon});
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        width: 148,
        margin: const EdgeInsets.only(left: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panelBlack,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: gold.withValues(alpha: .17)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: gold, size: 31),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ]),
          ],
        ),
      );
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('الإشعارات')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _NotificationRow(icon: Icons.movie, title: 'مرحباً بك في GOLD STREAM', detail: 'سيصلك هنا تنبيه عند إضافة محتوى جديد.'),
            _NotificationRow(icon: Icons.system_update, title: 'تحديثات التطبيق', detail: 'سننبهك عند توفر إصدار جديد للتنزيل.'),
            _EmptyState(
              icon: Icons.notifications_active_outlined,
              title: 'إشعارات فورية قيد التجهيز',
              message: 'سيتم ربط الإرسال الفوري بخدمة الإشعارات والخادم في المرحلة التالية.',
            ),
          ],
        ),
      );
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({required this.icon, required this.title, required this.detail});
  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Card(
        color: panelBlack,
        child: ListTile(
          leading: CircleAvatar(backgroundColor: gold.withValues(alpha: .15), child: Icon(icon, color: gold)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(detail, style: const TextStyle(color: Colors.white60)),
        ),
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: panelBlack, borderRadius: BorderRadius.circular(18)),
        child: Column(children: [
          Icon(icon, color: gold, size: 34),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white54, height: 1.5)),
        ]),
      );
}
