import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // اللون الأساسي للتطبيق
  static const Color primary = Color(0xFF527C9D);

  // حساب العمر من تاريخ الميلاد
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

      body: Obx(() {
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
                  color: const Color(0xFFE6F0F7),
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Column(
                  children: [

                    // صورة رمزية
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

                    // اسم المستخدم
                    Text(
                      c.user['name'] ?? '',
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263746),
                      ),
                    ),

                    const SizedBox(height: 5),

                    // العمر
                    Text(
                      '$age سنة',
                      style: const TextStyle(
                        color: Color(0xFF7B8995),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // عنوان القسم
              const Text(
                'المعلومات الشخصية',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // بطاقة المعلومات
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: const BorderSide(
                    color: Color(0xFFE2E8ED),
                  ),
                ),

                child: Column(
                  children: [

                    // الاسم
                    infoTile(
                      Icons.person_outline,
                      'الاسم',
                      c.user['name'],
                    ),

                    const Divider(height: 1),

                    // تاريخ الميلاد
                    infoTile(
                      Icons.calendar_month_outlined,
                      'تاريخ الميلاد',
                      '${birthDate.year}/${birthDate.month}/${birthDate.day}',
                    ),

                    const Divider(height: 1),

                    // الجنس
                    infoTile(
                      Icons.wc_outlined,
                      'الجنس',
                      c.user['gender'],
                    ),

                    const Divider(height: 1),

                    // فصيلة الدم
                    infoTile(
                      Icons.bloodtype_outlined,
                      'فصيلة الدم',
                      c.user['bloodType'],
                    ),

                    const Divider(height: 1),

                    // الأمراض المزمنة
                    infoTile(
                      Icons.medical_services_outlined,
                      'الأمراض المزمنة',
                      c.user['chronicDiseases'],
                    ),

                    const Divider(height: 1),

                    // الحساسية
                    infoTile(
                      Icons.warning_amber_outlined,
                      'الحساسية',
                      c.user['allergies'],
                    ),
                  ],
                ),
              ),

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

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // عنصر عرض معلومة واحدة
  Widget infoTile(IconData icon, String title, dynamic value) {
    return ListTile(
      leading: Icon(
        icon,
        color: primary,
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 13),
      ),
      subtitle: Text(
        value == null || value.toString().isEmpty
            ? 'غير محدد'
            : value.toString(),
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // نافذة تعديل البيانات
  void editData(BuildContext context, SettingsController c) {

    // الحقول التي تحتوي على نصوص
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

                  // تجهيز البيانات الجديدة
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