import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/user_storage.dart';
import 'main_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final diseasesController = TextEditingController();
  final allergiesController = TextEditingController();

  DateTime? birthDate;
  String? gender;
  String? bloodType;

  bool isSaving = false;

  // اختيار تاريخ الميلاد
  Future<void> selectBirthDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        birthDate = date;
      });
    }
  }

  // حساب العمر
  int calculateAge(DateTime date) {
    final today = DateTime.now();

    int age = today.year - date.year;

    if (today.month < date.month ||
        (today.month == date.month &&
            today.day < date.day)) {
      age--;
    }

    return age;
  }

  // حفظ بيانات المستخدم
  Future<void> saveData() async {
    if (!formKey.currentState!.validate()) return;

    if (birthDate == null || gender == null) {
      Get.snackbar('تنبيه', 'يرجى إكمال البيانات المطلوبة');
      return;
    }

    setState(() => isSaving = true);

    try {
      final user = {
        'name': nameController.text.trim(),
        'birthDate': birthDate!.toIso8601String(),
        'gender': gender,
        'bloodType': bloodType ?? '',
        'chronicDiseases': diseasesController.text.trim(),
        'allergies': allergiesController.text.trim(),
      };

      await UserStorage.saveUser(user);

      Get.off(() => const MainScreen());
    } catch (e) {
      Get.snackbar('خطأ', 'تعذر حفظ البيانات');
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    diseasesController.dispose();
    allergiesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 65,
                  color: Color(0xFF527C9D),
                ),

                const SizedBox(height: 12),

                const Text(
                  'مرحباً بك في عيادتك',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'أدخل بياناتك الشخصية لإعداد ملفك الشخصي',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // الاسم
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'الاسم',
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال الاسم';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // تاريخ الميلاد
                OutlinedButton.icon(
                  onPressed: selectBirthDate,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(
                    birthDate == null
                        ? 'اختر تاريخ الميلاد'
                        : '${birthDate!.year}/${birthDate!.month}/${birthDate!.day} - العمر ${calculateAge(birthDate!)} سنة',
                  ),
                ),

                const SizedBox(height: 16),

                // الجنس
                DropdownButtonFormField<String>(
                  value: gender,
                  decoration: const InputDecoration(
                    labelText: 'الجنس',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  items: ['ذكر', 'أنثى'].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => gender = value);
                  },
                ),

                const SizedBox(height: 16),

                // فصيلة الدم
                DropdownButtonFormField<String>(
                  value: bloodType,
                  decoration: const InputDecoration(
                    labelText: 'فصيلة الدم (اختياري)',
                    prefixIcon: Icon(Icons.bloodtype_outlined),
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    'A+', 'A-', 'B+', 'B-',
                    'AB+', 'AB-', 'O+', 'O-'
                  ].map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => bloodType = value);
                  },
                ),

                const SizedBox(height: 16),

                // الأمراض المزمنة
                TextFormField(
                  controller: diseasesController,
                  decoration: const InputDecoration(
                    labelText: 'الأمراض المزمنة (اختياري)',
                    hintText: 'اكتب الأمراض إن وجدت',
                    prefixIcon: Icon(Icons.medical_services_outlined),
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),

                const SizedBox(height: 16),

                // الحساسية
                TextFormField(
                  controller: allergiesController,
                  decoration: const InputDecoration(
                    labelText: 'الحساسية (اختياري)',
                    hintText: 'اكتب أنواع الحساسية إن وجدت',
                    prefixIcon: Icon(Icons.warning_amber_outlined),
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  onPressed: isSaving ? null : saveData,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: isSaving
                      ? const CircularProgressIndicator()
                      : const Text('حفظ ومتابعة'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}