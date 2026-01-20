import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1877F2),
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Account Settings Section
            _buildSettingsSection(
              'Account Settings',
              [
                _buildSettingsItem(
                  icon: Icons.person_outline,
                  title: 'Personal Information',
                  subtitle: 'Name, email, phone number',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.lock_outline,
                  title: 'Password',
                  subtitle: 'Change your password',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.security,
                  title: 'Security',
                  subtitle: 'Two-factor authentication',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 10),
            // Privacy Section
            _buildSettingsSection(
              'Privacy',
              [
                _buildSettingsItem(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Settings',
                  subtitle: 'Control who can see your posts',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.block,
                  title: 'Blocked Users',
                  subtitle: 'Manage blocked accounts',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.people_outline,
                  title: 'Friends',
                  subtitle: 'Manage your friend list',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 10),
            // Notifications Section
            _buildSettingsSection(
              'Notifications',
              [
                _buildSettingsItem(
                  icon: Icons.notifications_outlined,
                  title: 'Push Notifications',
                  subtitle: 'Enable or disable notifications',
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                    activeColor: const Color(0xFF1877F2),
                  ),
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.email_outlined,
                  title: 'Email Notifications',
                  subtitle: 'Manage email alerts',
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                    activeColor: const Color(0xFF1877F2),
                  ),
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.sms_outlined,
                  title: 'SMS Notifications',
                  subtitle: 'Text message alerts',
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                    activeColor: const Color(0xFF1877F2),
                  ),
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 10),
            // General Section
            _buildSettingsSection(
              'General',
              [
                _buildSettingsItem(
                  icon: Icons.language,
                  title: 'Language',
                  subtitle: 'English (US)',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.dark_mode_outlined,
                  title: 'Dark Mode',
                  subtitle: 'Appearance settings',
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                    activeColor: const Color(0xFF1877F2),
                  ),
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.storage,
                  title: 'Storage',
                  subtitle: 'Manage app storage',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 10),
            // Support Section
            _buildSettingsSection(
              'Support',
              [
                _buildSettingsItem(
                  icon: Icons.help_outline,
                  title: 'Help Center',
                  subtitle: 'Get help and support',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.info_outline,
                  title: 'About',
                  subtitle: 'App version and info',
                  onTap: () {},
                ),
                _buildSettingsItem(
                  icon: Icons.logout,
                  title: 'Log Out',
                  subtitle: 'Sign out of your account',
                  textColor: Colors.red,
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: textColor ?? const Color(0xFF1877F2),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            )
          : null,
      trailing: trailing ?? const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }
}
