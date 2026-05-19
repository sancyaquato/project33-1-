import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'safety_check_screen.dart';
import 'video_lessons_screen.dart';
import 'welding_calculator_screen.dart';
import 'forum_screen.dart';
import 'defects_screen.dart';
import 'gost_list_screen.dart';
import 'storage_service.dart';
import 'user_model.dart';

void main() {
  runApp(const WeldingApp());
}

class WeldingApp extends StatelessWidget {
  const WeldingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Сварочный помощник',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2C3E50),
      ),
      home: const AuthCheck(),
    );
  }
}

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserProfile?>(
      future: StorageService().getCurrentUser(),  // ← ПРОВЕРЯЕТ ТЕКУЩЕГО ПОЛЬЗОВАТЕЛЯ
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData && snapshot.data != null) {
          return const MainMenu();  // ← ЕСТЬ ПОЛЬЗОВАТЕЛЬ → ГЛАВНЫЙ ЭКРАН
        }
        return const LoginScreen();  // ← НЕТ ПОЛЬЗОВАТЕЛЯ → ЭКРАН ВХОДА
      },
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 57, 81, 106),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'СВАРОЧНЫЙ ПОМОЩНИК',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Colors.white),
        ),
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Добро пожаловать!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: Column(
                  children: [
                    _buildBlockedChatButton(),
                    const SizedBox(height: 24),
                    _buildBigButton(
                      title: 'Проверка на ТБ',
                      subtitle: 'Техника безопасности при сварке',
                      imagePath: 'assets/images/9971507.png',
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4CA1AF), Color(0xFF2C3E50)],
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SafetyCheckScreen()),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBlockedChatButton() {
    return Expanded(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2C3E50), Color(0xFF4CA1AF)],
              ),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white.withOpacity(0.2),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/beta2.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Чат с AI-помощником',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const Text('В разработке', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.build, color: Colors.white, size: 16),
                  SizedBox(width: 8),
                  Text('Скоро', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(32), color: Colors.black.withOpacity(0.3)),
              child: const Center(child: Icon(Icons.lock, size: 48, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBigButton({
    required String title,
    required String subtitle,
    String? imagePath,
    required Gradient gradient,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (imagePath != null)
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white.withOpacity(0.2),
                      image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
                    ),
                  ),
                const SizedBox(height: 24),
                Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 12),
                Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.8))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserProfile?>(
      future: StorageService().getCurrentUser(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return Drawer(
          backgroundColor: const Color(0xFFF5F7F9),
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(colors: [Color(0xFF2C3E50), Color(0xFF4CA1AF)]),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                            child: Center(
                              child: Text(
                                user != null && user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user?.name ?? 'Пользователь',
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                                if (user != null)
                                  Text(
                                    '${user.qualification} разряд • ${user.experience} лет',
                                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.8)),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
                        },
                        icon: const Icon(Icons.person, color: Colors.white, size: 18),
                        label: const Text('Мой профиль', style: TextStyle(color: Colors.white)),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(0, 30)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    children: [
                      _buildDrawerItem(
                        icon: Icons.play_circle_filled,
                        title: 'Видеоуроки',
                        subtitle: 'Обучающие материалы',
                        color: const Color(0xFFE67E22),
                        screen: const VideoLessonsScreen(),
                      ),
                      _buildDrawerItem(
                        icon: Icons.calculate,
                        title: 'Калькулятор',
                        subtitle: 'Расчет параметров',
                        color: const Color(0xFF3498DB),
                        screen: const WeldingCalculatorScreen(),
                      ),
                      _buildDrawerItem(
                        icon: Icons.report_problem,
                        title: 'Дефекты сварки',
                        subtitle: 'Типы и устранение',
                        color: const Color(0xFFE74C3C),
                        screen: const DefectsScreen(),
                      ),
                      _buildDrawerItem(
                        icon: Icons.menu_book,
                        title: 'ГОСТы и стандарты',
                        subtitle: 'Нормативная документация',
                        color: const Color(0xFF27AE60),
                        screen: const GostListScreen(),
                      ),
                      const Divider(height: 32, indent: 24, endIndent: 24),
                      _buildDrawerItem(
                        icon: Icons.forum_outlined,
                        title: 'Форум',
                        subtitle: 'Общение с коллегами',
                        color: const Color(0xFF8E44AD),
                        screen: const ForumScreen(),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton.icon(
                    onPressed: () async {
                      await StorageService().logout();
                      if (context.mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      }
                    },
                    icon: const Icon(Icons.logout, color: Colors.red),
                    label: const Text('Выйти', style: TextStyle(color: Colors.red)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Widget screen,
  }) {
    return Builder(
      builder: (context) => ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
        onTap: () {
          Navigator.pop(context);
          Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
        },
      ),
    );
  }
}