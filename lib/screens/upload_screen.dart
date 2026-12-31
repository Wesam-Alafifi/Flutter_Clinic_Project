
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  // اختيار صورة أو ملف PDF
  Future<void> selectFile(BuildContext context) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
      withData: true,
    );

    // التأكد من اختيار ملف
    if (result == null) return;

    final file = result.files.first;

    // إذا كان الملف صورة
    if (['jpg', 'jpeg', 'png'].contains(
      file.extension?.toLowerCase(),
    )) {

      // عرض الصورة في Dialog
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('معاينة الفحص'),

            content: Image.memory(
              file.bytes!,
              fit: BoxFit.contain,
              height: 300,
            ),

            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إغلاق'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('رفع فحص طبي'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.upload_file,
              size: 70,
            ),

            const SizedBox(height: 20),

            const Text('اختر صورة الفحص أو ملف PDF'),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => selectFile(context),
              child: const Text('اختيار ملف'),
            ),

          ],
        ),
      ),
    );
  }
}
