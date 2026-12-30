import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/user_storage.dart';
import '../screens/main_screen.dart';

class RegistrationController extends GetxController {

  // حقول البيانات
  final name = TextEditingController();
  final diseases = TextEditingController();
  final allergies = TextEditingController();

  // البيانات المتغيرة
  Rxn<DateTime> birthDate = Rxn<DateTime>();
  var gender = ''.obs;
  var bloodType = ''.obs;

  // اختيار تاريخ الميلاد
  void selectDate(DateTime date) {
    birthDate.value = date;
  }

  // حساب العمر
  int get age {
    final date = birthDate.value!;
    final today = DateTime.now();

    int result = today.year - date.year;

    if (today.month < date.month ||
        (today.month == date.month && today.day < date.day)) {
      result--;
    }

    return result;
  }

  // حفظ البيانات
  Future<void> saveData() async {

    if (name.text.trim().isEmpty ||
        birthDate.value == null ||
        gender.value.isEmpty) {
      Get.snackbar('تنبيه', 'أكمل البيانات المطلوبة');
      return;
    }

    final user = {
      'name': name.text.trim(),
      'birthDate': birthDate.value!.toIso8601String(),
      'gender': gender.value,
      'bloodType': bloodType.value,
      'chronicDiseases': diseases.text.trim(),
      'allergies': allergies.text.trim(),
    };

    await UserStorage.saveUser(user);

    Get.offAll(() => const MainScreen());
  }

  @override
  void onClose() {
    name.dispose();
    diseases.dispose();
    allergies.dispose();
    super.onClose();
  }
}