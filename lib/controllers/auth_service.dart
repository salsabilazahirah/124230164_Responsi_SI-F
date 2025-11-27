import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/data_model.dart';

class AuthService {
  static const String _keyUsername = 'username';
  static const String _keyIsLogin = 'isLogin';

  // Simpan data login
  Future<void> login(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, username);
    await prefs.setBool(_keyIsLogin, true);
  }

  // Cek apakah user sudah login
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLogin) ?? false;
  }

  // Ambil username
  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  // Logout (Hapus sesi)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Register user (simpan username)
  Future<void> register(String username) async {
    final prefs = await SharedPreferences.getInstance();
    // Simpan username ke daftar user (list)
    List<String> users = prefs.getStringList('users') ?? [];
    if (!users.contains(username)) {
      users.add(username);
      await prefs.setStringList('users', users);
    }
  }

  // Cek apakah username sudah terdaftar
  Future<bool> isRegistered(String username) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList('users') ?? [];
    return users.contains(username);
  }

  // Favorite
  Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorite_ids')?.map(int.parse).toList() ?? [];
  }

  Future<void> addFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ids = prefs.getStringList('favorite_ids') ?? [];
    if (!ids.contains(id.toString())) {
      ids.add(id.toString());
      await prefs.setStringList('favorite_ids', ids);
    }
  }

  Future<void> removeFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ids = prefs.getStringList('favorite_ids') ?? [];
    ids.remove(id.toString());
    await prefs.setStringList('favorite_ids', ids);
  }

  Future<bool> isFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> ids = prefs.getStringList('favorite_ids') ?? [];
    return ids.contains(id.toString());
  }

  Future<void> saveFavoriteData(Restaurants data) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> datas = prefs.getStringList('favorite_data') ?? [];
    if (!datas.any((d) => jsonDecode(d)['id'] == data.id)) {
      datas.add(jsonEncode({
        'id': data.id,
        'name' : data.name,
        'description' : data.description,
        'pictureId' : data.pictureId,
        'city' : data.city,
        'rating' : data.rating,
      }));
      await prefs.setStringList('favorite_data', datas);
    }
  }

  Future<void> removeFavoriteData(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> datas = prefs.getStringList('favorite_data') ?? [];
    datas.removeWhere((d) => jsonDecode(d)['id'] == id);
    await prefs.setStringList('favorite_data', datas);
  }

  Future<List<Restaurants>> getFavoriteData() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> datas = prefs.getStringList('favorite_data') ?? [];
    return datas.map((d) => Restaurants.fromJson(jsonDecode(d))).toList();
  }
}
