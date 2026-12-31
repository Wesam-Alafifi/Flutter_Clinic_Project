import 'package:get/get.dart';
import '../services/user_storage.dart';

class SettingsController extends GetxController {

  // بيانات المستخدم
  var user = {}.obs;
  // حالة الوضع الداكن
  var isDark = false.obs;


  // قراءة البيانات عند فتح الإعدادات
  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  // جلب البيانات من الملف
  Future<void> loadUser() async {
    final data = await UserStorage.getUser();

    if (data != null) {
      user.value = data;
    }
  }

  // تعديل بيانات المستخدم وحفظها
  Future<void> updateUser(Map<String, dynamic> data) async {
    await UserStorage.saveUser(data);

    // تحديث البيانات المعروضة
    user.value = data;

    Get.snackbar('نجاح', 'تم تحديث البيانات');
  }



// تحديث حالة الثيم وحفظها محليًا
  Future<void> updateThemeState(bool value) async {
    isDark.value = value;

    // حفظ الاختيار في ملف المستخدم
    await UserStorage.saveTheme(value);
  }
  }
