import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'user_model.dart';

class StorageService {
  static const String _usersKey = 'all_users';
  static const String _currentUserKey = 'current_user';

  // 📝 РЕГИСТРАЦИЯ
  Future<bool> register(UserProfile user) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await getAllUsers();
    
    // Проверка - есть ли такой email
    if (users.any((u) => u.email == user.email)) {
      print('❌ Email уже существует: ${user.email}');
      return false;
    }
    
    users.add(user);
    final usersJson = users.map((u) => u.toJson()).toList();
    await prefs.setString(_usersKey, jsonEncode(usersJson));
    print('✅ Регистрация успешна: ${user.name} (${user.email})');
    return true;
  }

  // 🔑 ВХОД
  Future<UserProfile?> login(String email, String password) async {
    final users = await getAllUsers();
    try {
      final user = users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
      print('✅ Вход выполнен: ${user.name} (${user.email})');
      return user;
    } catch (e) {
      print('❌ Ошибка входа: неверный email или пароль');
      return null;
    }
  }

  // 💾 СОХРАНИТЬ ТЕКУЩЕГО ПОЛЬЗОВАТЕЛЯ
  Future<void> setCurrentUser(UserProfile user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserKey, jsonEncode(user.toJson()));
    print('✅ Текущий пользователь сохранен: ${user.name}');
  }

  // 👤 ПОЛУЧИТЬ ТЕКУЩЕГО ПОЛЬЗОВАТЕЛЯ
  Future<UserProfile?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_currentUserKey);
    if (json != null) {
      print('✅ Загружен текущий пользователь');
      return UserProfile.fromJson(jsonDecode(json));
    }
    print('❌ Нет сохраненного пользователя');
    return null;
  }

  // 🚪 ВЫХОД
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
    print('✅ Выход выполнен');
  }

  // 📋 ПОЛУЧИТЬ ВСЕХ ПОЛЬЗОВАТЕЛЕЙ
  Future<List<UserProfile>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    if (usersJson != null) {
      final List<dynamic> list = jsonDecode(usersJson);
      print('✅ Загружено ${list.length} пользователей');
      return list.map((json) => UserProfile.fromJson(json)).toList();
    }
    print('❌ Нет сохраненных пользователей');
    return [];
  }

  // 🗑️ УДАЛИТЬ ВСЕХ ПОЛЬЗОВАТЕЛЕЙ (для тестов)
  Future<void> clearAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_usersKey);
    await prefs.remove(_currentUserKey);
    print('✅ Все пользователи удалены');
  }
}