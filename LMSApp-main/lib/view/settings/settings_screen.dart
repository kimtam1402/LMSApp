import 'package:flutter_application_1/bloc/font/font_bloc.dart';
import 'package:flutter_application_1/bloc/font/font_event.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/services/font_service.dart';
import 'package:flutter_application_1/view/settings/widgets/setting_section.dart';
import 'package:flutter_application_1/view/settings/widgets/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/routes/app_routes.dart';
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
          ), // TextStyle
        ), // Text
        backgroundColor: AppColors.primary,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ), // Icon
        ), // IconButton
        iconTheme: const IconThemeData(color: Colors.white),
      ), // AppBar
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SettingSection(
                title: 'App Preferences',
                children: [
                  SettingTile(
                    title: 'Download over Wi-Fi only',
                    icon: Icons.wifi_outlined,
                    trailing: Switch(
                      value: true,
                      onChanged: (value) {},
                      activeColor: AppColors.primary,
                    ), // Switch
                  ), // SettingTile
                ],
              ), // SettingSection
              const SizedBox(height: 24),
              SettingSection(
                title: 'Content',
                children: [
                  SettingTile(
                    title: 'Download Quality',
                    icon: Icons.high_quality_outlined,
                    trailing: DropdownButton<String>(
                      onChanged: (value) {},
                      underline: const SizedBox(),
                      value: 'High',
                      items: ['Low', 'Medium', 'High']
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ), // DropdownMenuItem
                          )
                          .toList(),
                    ), // DropdownButton
                  ), // SettingTile
                  SettingTile(
                    title: 'Auto-play Videos',
                    icon: Icons.play_circle_outline,
                    trailing: Switch(
                      value: false,
                      onChanged: (value) {},
                      activeColor: AppColors.primary,
                    ), // Switch
                  ), // SettingTile
                ],
              ), // SettingSection
              const SizedBox(height: 24),
              SettingSection(
                title: 'Privacy',
                children: [
                  SettingTile(
                    title: 'Privacy Policy',
                    icon: Icons.privacy_tip_outlined,
                    onTap: () => Get.toNamed(AppRoutes.privacyPolicy),
                  ), // SettingTile
                  SettingTile(
                    title: 'Terms of Service',
                    icon: Icons.description_outlined,
                    onTap: () => Get.toNamed(AppRoutes.termsConditions),
                  ), // SettingTile
                ],
              ), // SettingSection
              const SizedBox(height: 24),
              SettingSection(
                title: 'Text Settings',
                children: [
                  SettingTile(
                    title: 'Font Size',
                    icon: Icons.format_size,
                    trailing: DropdownButton<String>(
                      value: FontService.currentFontScale == 0.8
                          ? 'Small'
                          : FontService.currentFontScale == 1.0
                              ? 'Normal'
                              : FontService.currentFontScale == 1.2
                                  ? 'Large'
                                  : 'Extra Large',
                      items: FontService.fontSizeScales.keys
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ), // DropdownMenuItem
                          )
                          .toList(),
                      onChanged: (value) async {
                        if (value != null) {
                          context.read<FontBloc>().add(
                                UpdateFontScale(
                                  FontService.fontSizeScales[value]!,
                                ), // UpdateFontScale
                              );
                        }
                      },
                      underline: const SizedBox(),
                    ), // DropdownButton
                  ), // SettingTile
                  SettingTile(
                    title: 'Font Family',
                    icon: Icons.font_download,
                    trailing: DropdownButton<String>(
                      value: FontService.availableFonts.entries
                          .firstWhere(
                            (e) => e.value == FontService.currentFontFamily,
                          )
                          .key,
                      items: FontService.availableFonts.keys
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ), // DropdownMenuItem
                          )
                          .toList(),
                      onChanged: (value) async {
                        if (value != null) {
                          context.read<FontBloc>().add(
                                UpdateFontFamily(
                                  FontService.availableFonts[value]!,
                                ), // UpdateFontFamily
                              );
                        }
                      },
                      underline: const SizedBox(),
                    ), // DropdownButton
                  ), // SettingTile
                ],
              ), // SettingSection
              const SizedBox(height: 24),
              SettingSection(
                title: 'App Info',
                children: [
                  SettingTile(
                    title: 'Version',
                    icon: Icons.info_outline,
                    trailing: Text(
                      '1.0.0',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                    ), // Text
                  ), // SettingTile
                ],
              ), // SettingSection
            ],
          ), // Column
        ), // Padding
      ), // SingleChildScrollView
    ); // Scaffold
  }
}

