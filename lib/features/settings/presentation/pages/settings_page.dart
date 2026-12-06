import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/currency_selector_pill.dart';
import '../controllers/settings_controller.dart';
import '../widgets/sub_notification_tile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final SettingsController controller;
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  bool _initializedControllers = false;

  @override
  void initState() {
    super.initState();
    controller = Get.find<SettingsController>();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
  }

  void _syncControllersWithProfile() {
    final profile = controller.userProfile.value;
    if (profile != null && !_initializedControllers) {
      _nameController.text = profile.name;
      _emailController.text = profile.email;
      _phoneController.text = profile.phone;
      _initializedControllers = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final settings = controller.appSettings.value;
      final profile = controller.userProfile.value;

      if (settings == null || profile == null) {
        return const Scaffold(body: Center(child: Text('Failed to load settings')));
      }

      _syncControllersWithProfile();

      final isRtl = settings.language == 'ar';
      final theme = Theme.of(context);

      return Directionality(
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            title: Text('settings'.tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            actions: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: CurrencySelectorPill(),
              ),
              IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // User Profile Card with Editable Text Fields
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 26,
                            backgroundColor: AppTheme.secondaryTeal,
                            child: Icon(Icons.person, color: Colors.white, size: 30),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(profile.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondaryTeal.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.verified, color: AppTheme.secondaryTeal, size: 12),
                                          const SizedBox(width: 2),
                                          Text('verified'.tr, style: const TextStyle(color: AppTheme.secondaryTeal, fontSize: 10, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text('بيانات الملف الشخصي والمستخدم', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                              ],
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {
                              controller.updateUserProfile(
                                name: _nameController.text.trim(),
                                email: _emailController.text.trim(),
                                phone: _phoneController.text.trim(),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryNavy,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            icon: const Icon(Icons.save, size: 14),
                            label: const Text('حفظ', style: TextStyle(fontSize: 11)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Name Field
                      Text('الاسم الكامل', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'الاسم الكامل',
                          prefixIcon: const Icon(Icons.person_outline, size: 20, color: AppTheme.primaryNavy),
                          filled: true,
                          fillColor: theme.colorScheme.surfaceContainerLow,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Email Field
                      Text('البريد الإلكتروني', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'البريد الإلكتروني',
                          prefixIcon: const Icon(Icons.email_outlined, size: 20, color: AppTheme.primaryNavy),
                          filled: true,
                          fillColor: theme.colorScheme.surfaceContainerLow,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Phone Field
                      Text('رقم الجوال', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          hintText: 'رقم الجوال',
                          prefixIcon: const Icon(Icons.phone_outlined, size: 20, color: AppTheme.primaryNavy),
                          filled: true,
                          fillColor: theme.colorScheme.surfaceContainerLow,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppTheme.radiusSm), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Personal Mode vs Store Mode Segmented Selector
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.setMode('personal'),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: profile.activeMode == 'personal'
                                        ? theme.colorScheme.surfaceContainerLowest
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                    boxShadow: profile.activeMode == 'personal'
                                        ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))]
                                        : [],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.person, size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        'mode_personal'.tr,
                                        style: TextStyle(
                                          fontWeight: profile.activeMode == 'personal' ? FontWeight.bold : FontWeight.normal,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.setMode('store'),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: profile.activeMode == 'store'
                                        ? theme.colorScheme.surfaceContainerLowest
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                    boxShadow: profile.activeMode == 'store'
                                        ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))]
                                        : [],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.storefront, size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        'mode_store'.tr,
                                        style: TextStyle(
                                          fontWeight: profile.activeMode == 'store' ? FontWeight.bold : FontWeight.normal,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        profile.activeMode == 'personal' ? 'mode_personal_desc'.tr : 'mode_store_desc'.tr,
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section 2: Financial Balance Overview
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.account_balance, color: AppTheme.secondaryTeal),
                              const SizedBox(width: 8),
                              Text('financials_and_currencies'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            ],
                          ),
                          Text('primary_and_accounting'.tr, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Balance Banner
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryNavy,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('actual_available_cash'.tr, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.secondaryTeal,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text('cash_and_bank'.tr, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${settings.availableBalance.toStringAsFixed(2)} ${settings.currencySymbol}',
                              style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section 3: General App Preferences
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.tune, color: AppTheme.secondaryTeal),
                          const SizedBox(width: 8),
                          Text('general_preferences'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Language Switcher (Segmented Selector)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ui_language'.tr, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => controller.toggleLanguage('ar'),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: settings.language == 'ar'
                                            ? theme.colorScheme.surfaceContainerLowest
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                        boxShadow: settings.language == 'ar'
                                            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))]
                                            : [],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text('arabic_rtl'.tr, style: TextStyle(fontWeight: settings.language == 'ar' ? FontWeight.bold : FontWeight.normal, fontSize: 13)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => controller.toggleLanguage('en'),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: settings.language == 'en'
                                            ? theme.colorScheme.surfaceContainerLowest
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                        boxShadow: settings.language == 'en'
                                            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, 2))]
                                            : [],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text('english_ltr'.tr, style: TextStyle(fontWeight: settings.language == 'en' ? FontWeight.bold : FontWeight.normal, fontSize: 13)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Theme Switcher (Visual Cards)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('appearance_and_theme'.tr, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              // Dark Mode Card
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => controller.toggleTheme(true),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: settings.isDarkMode
                                          ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6)
                                          : theme.colorScheme.surfaceContainerLow,
                                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                                      border: Border.all(
                                        color: settings.isDarkMode ? AppTheme.secondaryTeal : Colors.transparent,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 70,
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF0F172A),
                                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(width: 40, height: 6, decoration: BoxDecoration(color: Colors.white70, borderRadius: BorderRadius.circular(3))),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(width: 24, height: 12, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(3))),
                                                  Container(width: 18, height: 12, decoration: BoxDecoration(color: AppTheme.secondaryTeal, borderRadius: BorderRadius.circular(3))),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Container(
                                              width: 18,
                                              height: 18,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: settings.isDarkMode ? AppTheme.secondaryTeal : Colors.grey,
                                                  width: 2,
                                                ),
                                              ),
                                              child: settings.isDarkMode
                                                  ? Center(
                                                      child: Container(
                                                        width: 10,
                                                        height: 10,
                                                        decoration: const BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: AppTheme.secondaryTeal,
                                                        ),
                                                      ),
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 6),
                                            Text('dark_mode'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text('dark_mode_desc'.tr, style: TextStyle(color: Colors.grey.shade600, fontSize: 10)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Light Mode Card
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => controller.toggleTheme(false),
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: !settings.isDarkMode
                                          ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6)
                                          : theme.colorScheme.surfaceContainerLow,
                                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                                      border: Border.all(
                                        color: !settings.isDarkMode ? AppTheme.secondaryTeal : Colors.transparent,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 70,
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                            border: Border.all(color: Colors.grey.shade300),
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(width: 40, height: 6, decoration: BoxDecoration(color: AppTheme.primaryNavy, borderRadius: BorderRadius.circular(3))),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(width: 24, height: 12, decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(3))),
                                                  Container(width: 18, height: 12, decoration: BoxDecoration(color: AppTheme.secondaryTeal.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(3))),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Container(
                                              width: 18,
                                              height: 18,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: !settings.isDarkMode ? AppTheme.secondaryTeal : Colors.grey,
                                                  width: 2,
                                                ),
                                              ),
                                              child: !settings.isDarkMode
                                                  ? Center(
                                                      child: Container(
                                                        width: 10,
                                                        height: 10,
                                                        decoration: const BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: AppTheme.secondaryTeal,
                                                        ),
                                                      ),
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 6),
                                            Text('light_mode'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                          child: Text('light_mode_desc'.tr, style: TextStyle(color: Colors.grey.shade600, fontSize: 10)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Notifications Switch
                      SwitchListTile(
                        title: Text('direct_notifications'.tr, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                        value: settings.masterNotifications,
                        onChanged: (val) => controller.toggleMasterNotifications(val),
                        activeThumbColor: AppTheme.secondaryTeal,
                      ),
                      if (settings.masterNotifications) ...[
                        SubNotificationTile(
                          title: 'financial_alerts'.tr,
                          subtitle: 'financial_alerts_sub'.tr,
                          value: settings.financialAlerts,
                          onChanged: (v) => controller.toggleFinancialAlerts(v),
                        ),
                        SubNotificationTile(
                          title: 'inventory_alerts'.tr,
                          subtitle: 'inventory_alerts_sub'.tr,
                          value: settings.inventoryAlerts,
                          onChanged: (v) => controller.toggleInventoryAlerts(v),
                        ),
                        SubNotificationTile(
                          title: 'debt_reminders'.tr,
                          subtitle: 'debt_reminders_sub'.tr,
                          value: settings.debtReminders,
                          onChanged: (v) => controller.toggleDebtReminders(v),
                        ),
                        SubNotificationTile(
                          title: 'security_alerts'.tr,
                          subtitle: 'security_alerts_sub'.tr,
                          value: settings.securityAlerts,
                          onChanged: (v) => controller.toggleSecurityAlerts(v),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Section: Account Security & Access
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.security, color: AppTheme.secondaryTeal),
                          const SizedBox(width: 8),
                          Text('account_security_and_access'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: () {
                          Get.snackbar('change_password'.tr, 'password_reset_sent'.tr);
                        },
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: AppTheme.primaryNavy.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                                ),
                                child: const Icon(Icons.key, color: AppTheme.primaryNavy, size: 22),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('change_password'.tr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                    const SizedBox(height: 2),
                                    Text('password_last_updated'.tr, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                                  ],
                                ),
                              ),
                              Icon(
                                isRtl ? Icons.arrow_back_ios_new : Icons.arrow_forward_ios,
                                size: 16,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Sign Out Button
              ElevatedButton.icon(
                onPressed: () {
                  Get.defaultDialog(
                    title: 'sign_out'.tr,
                    content: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: Text(
                        'confirm_sign_out'.tr,
                        style: const TextStyle(fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    textConfirm: 'confirm_sign_out_btn'.tr,
                    textCancel: 'cancel'.tr,
                    confirmTextColor: Colors.white,
                    buttonColor: AppTheme.errorCrimson,
                    onConfirm: () {
                      SystemNavigator.pop();
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorCrimson,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.logout),
                label: Text('sign_out'.tr),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text('version'.tr, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ),
              const SizedBox(height: 20),
            ],
          ),
          bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
        ),
      );
    });
  }
}
