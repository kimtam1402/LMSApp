import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/models/course.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CertificateDialog extends StatelessWidget {
  final Course course;
  final VoidCallback onDownload;
  const CertificateDialog({
    super.key,
    required this.course,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Congratulations!'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 64,
            color: AppColors.primary,
          ),
          const SizedBox(height: 16),
          Text(
            'You have completed all lessons in "${course.title}"',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'You can now download your certificate of completion',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.secondary),
          ),
        ],
      ),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  'Later',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  Get.back();
                  onDownload();
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 12,
                  ),
                  backgroundColor: AppColors.primary,
                ),
                child: const Text(
                  'Later',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';

// class CertificateDialog extends StatelessWidget {
// final dynamic course;
// final VoidCallback onDownload;

//   const CertificateDialog({
//     super.key,
//     required this.course,
//     required this.onDownload,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final String courseTitle = course.title.toString();

//     final String issueDate =
//         '${DateTime.now().day}/'
//         '${DateTime.now().month}/'
//         '${DateTime.now().year}';

//     return Dialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: const EdgeInsets.all(20),

//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(20),

//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//         ),

//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [

//             // CLOSE BUTTON
//             Align(
//               alignment: Alignment.topRight,
//               child: IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: const Icon(Icons.close),
//               ),
//             ),

//             // CERTIFICATE PREVIEW
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(18),

//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFFDF5),
//                 border: Border.all(
//                   color: const Color(0xFFD4AF37),
//                   width: 3,
//                 ),
//                 borderRadius: BorderRadius.circular(8),
//               ),

//               child: Container(
//                 padding: const EdgeInsets.all(14),

//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: const Color(0xFFD4AF37),
//                     width: 1,
//                   ),
//                 ),

//                 child: Column(
//                   children: [

//                     const Icon(
//                       Icons.workspace_premium,
//                       color: Color(0xFFD4AF37),
//                       size: 65,
//                     ),

//                     const SizedBox(height: 12),

//                     const Text(
//                       'CERTIFICATE',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 25,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 2,
//                         color: Color(0xFF333333),
//                       ),
//                     ),

//                     const SizedBox(height: 5),

//                     const Text(
//                       'OF COMPLETION',
//                       style: TextStyle(
//                         fontSize: 13,
//                         letterSpacing: 3,
//                         color: Colors.grey,
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     const Text(
//                       'This certificate is proudly presented to',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black54,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     const Text(
//                       'Student Name',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 23,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFF222222),
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     const Text(
//                       'For successfully completing the course',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.black54,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     Text(
//                       courseTitle,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         fontSize: 17,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xFFB38B20),
//                       ),
//                     ),

//                     const SizedBox(height: 24),

//                     const Divider(
//                       color: Color(0xFFD4AF37),
//                     ),

//                     const SizedBox(height: 8),

//                     const Icon(
//                       Icons.verified,
//                       color: Color(0xFFD4AF37),
//                       size: 30,
//                     ),

//                     const Text(
//                       'E-LEARNING ACADEMY',
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1,
//                       ),
//                     ),

//                     const SizedBox(height: 8),

//                     Text(
//                       'Issue Date: $issueDate',
//                       style: const TextStyle(
//                         fontSize: 11,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),

//             // DOWNLOAD BUTTON
//             SizedBox(
//               width: double.infinity,
//               height: 50,

//               child: ElevatedButton.icon(
//                 onPressed: onDownload,

//                 icon: const Icon(
//                   Icons.download,
//                   color: Colors.white,
//                 ),

//                 label: const Text(
//                   'Download Certificate',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),

//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.black,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 8),

//             // CLOSE BUTTON
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text(
//                 'Close',
//                 style: TextStyle(
//                   color: Colors.grey,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
