import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animated_theme_switcher/animated_theme_switcher.dart';

import '../controllers/settings_controller.dart';
import '../theme/app_themes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // اللون الأساسي للتطبيق
  static const Color primary = Color(0xFF527C9D);

  // حساب العمر
  int calculateAge(DateTime date) {
    final today = DateTime.now();
    int age = today.year - date.year;

    if (today.month < date.month ||
        (today.month == date.month && today.day < date.day)) {
      age--;
    }

    return age;
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(SettingsController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),

      body: ThemeSwitchingArea(
        child: Obx(() {
          if (c.user.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final birthDate = DateTime.parse(c.user['birthDate']);
          final age = calculateAge(birthDate);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // بطاقة الملف الشخصي
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: primary,
                        child: Icon(
                          Icons.person,
                          size: 38,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        c.user['name'] ?? '',
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text('$age سنة'),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
// قسم المظهر
                const Text(
                  'المظهر',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Card(
                  child: ThemeSwitcher(
                    builder: (context) {
                      // معرفة الثيم الحالي
                      final isDark =
                          Theme.of(context).brightness == Brightness.dark;

                      return SwitchListTile(
                        secondary: Icon(
                          isDark ? Icons.dark_mode : Icons.light_mode,
                          color: primary,
                        ),

                        title: const Text('الوضع الداكن'),

                        subtitle: Text(
                          isDark ? 'مفعّل' : 'غير مفعّل',
                        ),

                        value: isDark,

                        // تبديل الثيم
                        onChanged: (value) {
                          ThemeSwitcher.of(context).changeTheme(
                            theme: value
                                ? AppThemes.darkTheme
                                : AppThemes.lightTheme,
                          );

                          // تحديث حالة GetX
                          c.updateThemeState(value);
                        },
                      );
                    },
                  ),
                ),
                // المعلومات الشخصية
                const Text(
                  'المعلومات الشخصية',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Card(
                  child: Column(
                    children: [
                      infoTile(
                        Icons.person_outline,
                        'الاسم',
                        c.user['name'],
                      ),

                      const Divider(height: 1),

                      infoTile(
                        Icons.calendar_month_outlined,
                        'تاريخ الميلاد',
                        '${birthDate.year}/${birthDate.month}/${birthDate.day}',
                      ),

                      const Divider(height: 1),

                      infoTile(
                        Icons.wc_outlined,
                        'الجنس',
                        c.user['gender'],
                      ),

                      const Divider(height: 1),

                      infoTile(
                        Icons.bloodtype_outlined,
                        'فصيلة الدم',
                        c.user['bloodType'],
                      ),

                      const Divider(height: 1),

                      infoTile(
                        Icons.medical_services_outlined,
                        'الأمراض المزمنة',
                        c.user['chronicDiseases'],
                      ),

                      const Divider(height: 1),

                      infoTile(
                        Icons.warning_amber_outlined,
                        'الحساسية',
                        c.user['allergies'],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),



                const SizedBox(height: 25),

                // زر تعديل البيانات
                SizedBox(
                  width: double.infinity,
                  height: 52,

                  child: ElevatedButton.icon(
                    onPressed: () => editData(context, c),

                    icon: const Icon(Icons.edit_outlined),

                    label: const Text(
                      'تعديل البيانات',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // عنصر عرض معلومة واحدة
  Widget infoTile(IconData icon, String title, dynamic value) {
    return ListTile(
      leading: const Icon(
        Icons.circle,
        size: 0,
      ),

      title: Row(
        children: [
          Icon(icon, color: primary),
          const SizedBox(width: 12),
          Text(title),
        ],
      ),

      subtitle: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Text(
          value == null || value.toString().isEmpty
              ? 'غير محدد'
              : value.toString(),
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // نافذة تعديل البيانات
  void editData(BuildContext context, SettingsController c) {

    // الحقول النصية
    final name = TextEditingController(text: c.user['name']);

    final diseases = TextEditingController(
      text: c.user['chronicDiseases'],
    );

    final allergies = TextEditingController(
      text: c.user['allergies'],
    );

    // القيم الحالية
    DateTime birthDate = DateTime.parse(c.user['birthDate']);
    String gender = c.user['gender'];
    String bloodType = c.user['bloodType'];

    Get.dialog(
      StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text(
              'تعديل الملف الشخصي',
              textAlign: TextAlign.center,
            ),

            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // الاسم
                  TextField(
                    controller: name,
                    decoration: const InputDecoration(
                      labelText: 'الاسم',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // تاريخ الميلاد
                  OutlinedButton.icon(
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: birthDate,
                        firstDate: DateTime(1920),
                        lastDate: DateTime.now(),
                      );

                      if (date != null) {
                        setState(() => birthDate = date);
                      }
                    },

                    icon: const Icon(Icons.calendar_month),

                    label: Text(
                      '${birthDate.year}/${birthDate.month}/${birthDate.day}',
                    ),
                  ),

                  const SizedBox(height: 12),

                  // الجنس
                  DropdownButtonFormField<String>(
                    value: gender,
                    decoration: const InputDecoration(
                      labelText: 'الجنس',
                    ),
                    items: ['ذكر', 'أنثى'].map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => gender = value);
                      }
                    },
                  ),

                  const SizedBox(height: 12),

                  // فصيلة الدم
                  DropdownButtonFormField<String>(
                    value: bloodType.isEmpty ? null : bloodType,
                    decoration: const InputDecoration(
                      labelText: 'فصيلة الدم',
                    ),
                    items: [
                      'A+', 'A-', 'B+', 'B-',
                      'AB+', 'AB-', 'O+', 'O-',
                    ].map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => bloodType = value);
                      }
                    },
                  ),

                  const SizedBox(height: 12),

                  // الأمراض المزمنة
                  TextField(
                    controller: diseases,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'الأمراض المزمنة',
                    ),
                  ),

                  const SizedBox(height: 12),

                  // الحساسية
                  TextField(
                    controller: allergies,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'الحساسية',
                    ),
                  ),
                ],
              ),
            ),

            // أزرار النافذة
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('إلغاء'),
              ),

              ElevatedButton(
                onPressed: () async {

                  // تجهيز البيانات
                  final data = {
                    'name': name.text.trim(),
                    'birthDate': birthDate.toIso8601String(),
                    'gender': gender,
                    'bloodType': bloodType,
                    'chronicDiseases': diseases.text.trim(),
                    'allergies': allergies.text.trim(),
                  };

                  // حفظ التعديلات
                  await c.updateUser(data);

                  Get.back();
                },

                child: const Text('حفظ'),
              ),
            ],
          );
        },
      ),
    );
  }
}