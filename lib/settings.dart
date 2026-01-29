import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_pos_app/utils/responsive.dart';
import 'package:flutter_pos_app/providers/auth_provider.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool notificationsEnabled = true;
  bool soundEnabled = true;
  bool autoAcceptOrders = false;
  bool lowStockAlerts = true;
  String selectedLanguage = 'English';
  String selectedCurrency = 'USD';
  String selectedTaxRate = '10%';

  @override
  Widget build(BuildContext context) {
    final contentPadding = Responsive.getPadding(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(contentPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topMenu(),
            const SizedBox(height: 30),
            _sectionTitle('General Settings'),
            const SizedBox(height: 16),
            _settingCard(
              icon: Icons.language,
              title: 'Language',
              subtitle: 'Select your preferred language',
              trailing: _dropdown(
                selectedLanguage,
                ['English', 'Spanish', 'French', 'German', 'Chinese'],
                (value) => setState(() => selectedLanguage = value!),
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.attach_money,
              title: 'Currency',
              subtitle: 'Set default currency',
              trailing: _dropdown(
                selectedCurrency,
                ['USD', 'EUR', 'GBP', 'JPY', 'INR'],
                (value) => setState(() => selectedCurrency = value!),
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.percent,
              title: 'Tax Rate',
              subtitle: 'Default tax percentage',
              trailing: _dropdown(
                selectedTaxRate,
                ['5%', '10%', '15%', '18%', '20%'],
                (value) => setState(() => selectedTaxRate = value!),
              ),
            ),
            const SizedBox(height: 30),
            _sectionTitle('Notifications'),
            const SizedBox(height: 16),
            _settingCard(
              icon: Icons.notifications,
              title: 'Push Notifications',
              subtitle: 'Enable order notifications',
              trailing: Switch(
                value: notificationsEnabled,
                onChanged: (value) =>
                    setState(() => notificationsEnabled = value),
                activeColor: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.volume_up,
              title: 'Sound Alerts',
              subtitle: 'Play sound for new orders',
              trailing: Switch(
                value: soundEnabled,
                onChanged: (value) => setState(() => soundEnabled = value),
                activeColor: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.inventory,
              title: 'Low Stock Alerts',
              subtitle: 'Get notified when items are low',
              trailing: Switch(
                value: lowStockAlerts,
                onChanged: (value) => setState(() => lowStockAlerts = value),
                activeColor: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 30),
            _sectionTitle('Order Management'),
            const SizedBox(height: 16),
            _settingCard(
              icon: Icons.auto_awesome,
              title: 'Auto Accept Orders',
              subtitle: 'Automatically accept incoming orders',
              trailing: Switch(
                value: autoAcceptOrders,
                onChanged: (value) => setState(() => autoAcceptOrders = value),
                activeColor: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 30),
            _sectionTitle('Restaurant Information'),
            const SizedBox(height: 16),
            _settingCard(
              icon: Icons.store,
              title: 'Restaurant Name',
              subtitle: 'Lorem Restaurant',
              trailing: IconButton(
                icon: const Icon(Icons.edit, size: 20),
                color: Colors.deepOrange,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.location_on,
              title: 'Address',
              subtitle: '123 Main Street, City, State 12345',
              trailing: IconButton(
                icon: const Icon(Icons.edit, size: 20),
                color: Colors.deepOrange,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.phone,
              title: 'Contact Number',
              subtitle: '+1 (555) 123-4567',
              trailing: IconButton(
                icon: const Icon(Icons.edit, size: 20),
                color: Colors.deepOrange,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 12),
            _settingCard(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'info@loremrestaurant.com',
              trailing: IconButton(
                icon: const Icon(Icons.edit, size: 20),
                color: Colors.deepOrange,
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 30),
            _sectionTitle('System'),
            const SizedBox(height: 16),
            _actionCard(
              icon: Icons.backup,
              title: 'Backup Data',
              subtitle: 'Create a backup of your data',
              color: Colors.blue,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _actionCard(
              icon: Icons.restore,
              title: 'Restore Data',
              subtitle: 'Restore from a previous backup',
              color: Colors.orange,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _actionCard(
              icon: Icons.help_outline,
              title: 'Help & Support',
              subtitle: 'Get help or contact support',
              color: Colors.green,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _actionCard(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: 'App version 1.0.0',
              color: Colors.purple,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _actionCard(
              icon: Icons.logout,
              title: 'Logout',
              subtitle: 'Sign out from your account',
              color: Colors.red,
              onTap: () async {
                final shouldLogout = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Logout'),
                    content: Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text('Logout', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
                
                if (shouldLogout == true) {
                  await ref.read(authProvider.notifier).logout();
                }
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _topMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                color: Colors.black87,
                fontSize: Responsive.getFontSize(context, 24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Text(
              'Manage your app preferences and settings',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: Responsive.getFontSize(context, 12),
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.save, size: 18),
          label: Text(
            'Save Changes',
            style: TextStyle(
              fontSize: Responsive.getFontSize(context, 14),
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
            padding: Responsive.scaledSymmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: Responsive.getFontSize(context, 18),
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _settingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Container(
      padding: Responsive.scaledPaddingAll(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: Responsive.scaledPaddingAll(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: Icon(icon,
                color: Colors.deepOrange, size: Responsive.scaleWidth(24)),
          ),
          SizedBox(width: Responsive.scaleWidth(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 15),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: Responsive.scaleHeight(4)),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 12),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: Responsive.scaledPaddingAll(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
          color: Colors.white,
          border: Border.all(color: Colors.grey[300]!, width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: Responsive.scaledPaddingAll(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
                color: color.withOpacity(0.1),
              ),
              child: Icon(icon, color: color, size: Responsive.scaleWidth(24)),
            ),
            SizedBox(width: Responsive.scaleWidth(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 15),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(4)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 12),
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                size: Responsive.scaleWidth(16), color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _dropdown(
      String value, List<String> items, Function(String?) onChanged) {
    return Container(
      padding: Responsive.scaledSymmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(8)),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: DropdownButton<String>(
        value: value,
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(
              item,
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 13),
                color: Colors.black87,
              ),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        underline: Container(),
        icon: Icon(Icons.arrow_drop_down, size: Responsive.scaleWidth(20)),
        isDense: true,
      ),
    );
  }
}
