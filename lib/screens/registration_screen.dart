import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/registration_controller.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // إنشاء الكنترولر
    final c = Get.put(RegistrationController());

    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // الاسم
            TextField(
              controller: c.name,
              decoration: const InputDecoration(labelText: 'الاسم'),
            ),

            const SizedBox(height: 15),

            // تاريخ الميلاد
            Obx(() => OutlinedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime(2000),
                  firstDate: DateTime(1920),
                  lastDate: DateTime.now(),
                );

                if (date != null) c.selectDate(date);
              },
              child: Text(
                c.birthDate.value == null
                    ? 'اختر تاريخ الميلاد'
                    : 'العمر ${c.age} سنة',
              ),
            )),

            const SizedBox(height: 15),

            // الجنس
            Obx(() => DropdownButtonFormField<String>(
              value: c.gender.value.isEmpty ? null : c.gender.value,
              decoration: const InputDecoration(labelText: 'الجنس'),
              items: ['ذكر', 'أنثى'].map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) => c.gender.value = value!,
            )),

            const SizedBox(height: 15),

            // فصيلة الدم
            Obx(() => DropdownButtonFormField<String>(
              value: c.bloodType.value.isEmpty ? null : c.bloodType.value,
              decoration: const InputDecoration(
                labelText: 'فصيلة الدم (اختياري)',
              ),
              items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
                  .map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) => c.bloodType.value = value!,
            )),

            const SizedBox(height: 15),

            // الأمراض المزمنة
            TextField(
              controller: c.diseases,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'الأمراض المزمنة (اختياري)',
              ),
            ),

            const SizedBox(height: 15),

            // الحساسية
            TextField(
              controller: c.allergies,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'الحساسية (اختياري)',
              ),
            ),

            const SizedBox(height: 25),

            // حفظ البيانات
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: c.saveData,
                child: const Text('حفظ ومتابعة'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}