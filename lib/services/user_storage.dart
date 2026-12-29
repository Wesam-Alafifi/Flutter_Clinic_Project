import 'dart:io';
import 'dart:convert';
import 'package:path_provider/path_provider.dart';

class UserStorage {

  // الحصول على ملف بيانات المستخدم
  static Future<File> getUserFile() async {
    final directory = await getApplicationDocumentsDirectory();

    return File('${directory.path}/user_data.json');
  }

  // حفظ بيانات المستخدم
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final file = await getUserFile();

    String data = jsonEncode(user);

    await file.writeAsString(data);
  }

  // قراءة بيانات المستخدم
  static Future<Map<String, dynamic>?> getUser() async {
    final file = await getUserFile();

    if (!await file.exists()) {
      return null;
    }

    String data = await file.readAsString();

    return jsonDecode(data);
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