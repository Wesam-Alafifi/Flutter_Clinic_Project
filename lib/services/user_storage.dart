import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';

class UserStorage {

  // الحصول على ملف بيانات المستخدم
  static Future<File> getUserFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/user_data.json');
  }

  // قراءة جميع البيانات من الملف
  static Future<Map<String, dynamic>> readData() async {
    final file = await getUserFile();

    if (!await file.exists()) {
      return {};
    }

    final data = await file.readAsString();

    return jsonDecode(data);
  }

  // حفظ بيانات المستخدم مع الحفاظ على البيانات الأخرى
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final data = await readData();

    // تحديث بيانات المستخدم دون حذف الثيم
    data.addAll(user);

    final file = await getUserFile();
    await file.writeAsString(jsonEncode(data));
  }

  // قراءة بيانات المستخدم
  static Future<Map<String, dynamic>?> getUser() async {
    final data = await readData();

    if (data.isEmpty) {
      return null;
    }

    return data;
  }

  // حفظ اختيار الثيم
  static Future<void> saveTheme(bool isDark) async {
    final data = await readData();

    // تخزين حالة الوضع الداكن
    data['isDark'] = isDark;

    final file = await getUserFile();
    await file.writeAsString(jsonEncode(data));
  }

  // قراءة اختيار الثيم
  static Future<bool> getTheme() async {
    final data = await readData();

    return data['isDark'] ?? false;
  }

  // التحقق من وجود بيانات المستخدم
  static Future<bool> hasUser() async {
    final file = await getUserFile();
    return file.exists();
  }

  // حذف بيانات المستخدم
  static Future<void> deleteUser() async {
    final file = await getUserFile();

    if (await file.exists()) {
      await file.delete();
    }
  }
}