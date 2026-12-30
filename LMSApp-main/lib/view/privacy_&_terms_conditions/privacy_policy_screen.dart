import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/view/privacy_&_terms_conditions/widgets/legal_document_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.white),
        ), // Text
        backgroundColor: AppColors.primary,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ), // Icon
        ), // IconButton
      ), // AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last Updated: March 15, 2025',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.secondary,
              ),
            ), // Text
            const SizedBox(height: 24),
            const LegalDocumentSection(
              title: "1. Information We Collect",
              content:
                  "We collect information that you provide directly to us, including but not limited to your name, email address, and learning progress.",
            ), // LegalDocumentSection
            const LegalDocumentSection(
              title: "2. How We Use Your Information",
              content:
                  "We use the information we collect to provide, maintain and improve our services, to personalize your learning experience, and to communicate with you.",
            ), // LegalDocumentSection
            const LegalDocumentSection(
              title: "3. Data Security",
              content:
                  "We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction.",
            ), // LegalDocumentSection
            const LegalDocumentSection(
              title: "4. Your Rights",
              content:
                  "You have the right to access, correct, or delete your personal information. You can manage your privacy settings or contact us at any time for assistance.",
            ), // LegalDocumentSection
          ],
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}
