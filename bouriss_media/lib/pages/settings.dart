import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  int _hoveredIndex = -1;
  bool _isDarkMode = true;
  bool _notificationsEnabled = true;
  bool _privateAccount = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: MouseRegion(
          onEnter: (_) => setState(() => _hoveredIndex = -1),
          onExit: (_) => setState(() => _hoveredIndex = -2),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: _hoveredIndex == -1 ? Colors.red : Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Account Settings Section
            _buildSection('Account', [
              _buildSettingItem(
                0,
                'Private Account',
                'Make your account private',
                Icons.lock,
                isToggle: true,
                value: _privateAccount,
                onChanged: (value) => setState(() => _privateAccount = value),
              ),
              _buildSettingItem(
                1,
                'Change Password',
                'Update your password',
                Icons.vpn_key,
              ),
              _buildSettingItem(
                2,
                'Blocked Users',
                'Manage blocked users',
                Icons.block,
              ),
            ]),
            const SizedBox(height: 24),
            // Display Settings Section
            _buildSection('Display', [
              _buildSettingItem(
                3,
                'Dark Mode',
                'Toggle dark mode',
                Icons.dark_mode,
                isToggle: true,
                value: _isDarkMode,
                onChanged: (value) => setState(() => _isDarkMode = value),
              ),
              _buildSettingItem(
                4,
                'Text Size',
                'Adjust text size',
                Icons.text_fields,
              ),
              _buildSettingItem(
                5,
                'Language',
                'Choose language',
                Icons.language,
              ),
            ]),
            const SizedBox(height: 24),
            // Notifications Section
            _buildSection('Notifications', [
              _buildSettingItem(
                6,
                'Enable Notifications',
                'Receive notifications',
                Icons.notifications,
                isToggle: true,
                value: _notificationsEnabled,
                onChanged: (value) => setState(() => _notificationsEnabled = value),
              ),
              _buildSettingItem(
                7,
                'Push Notifications',
                'Receive push notifications',
                Icons.notifications_active,
              ),
              _buildSettingItem(
                8,
                'Email Notifications',
                'Receive email updates',
                Icons.email,
              ),
            ]),
            const SizedBox(height: 24),
            // About Section
            _buildSection('About', [
              _buildSettingItem(
                9,
                'App Version',
                'Version 1.0.0',
                Icons.info,
              ),
              _buildSettingItem(
                10,
                'Privacy Policy',
                'View privacy policy',
                Icons.privacy_tip,
              ),
              _buildSettingItem(
                11,
                'Terms & Conditions',
                'View terms',
                Icons.description,
              ),
            ]),
            const SizedBox(height: 24),
            // Logout Button
            MouseRegion(
              onEnter: (_) => setState(() => _hoveredIndex = 100),
              onExit: (_) => setState(() => _hoveredIndex = -1),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: _hoveredIndex == 100 ? Colors.red : Colors.red.shade900,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 12),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...items,
      ],
    );
  }

  Widget _buildSettingItem(
    int index,
    String title,
    String subtitle,
    IconData icon, {
    bool isToggle = false,
    bool value = false,
    Function(bool)? onChanged,
  }) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = -1),
      child: GestureDetector(
        onTap: isToggle ? null : () {},
        child: Container(
          color: _hoveredIndex == index ? Colors.grey.shade900 : Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                icon,
                color: _hoveredIndex == index ? Colors.red : Colors.white,
                size: 24,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (isToggle)
                Switch(
                  value: value,
                  onChanged: onChanged,
                  activeThumbColor: Colors.red,
                )
              else
                Icon(
                  Icons.arrow_forward_ios,
                  color: _hoveredIndex == index ? Colors.red : Colors.grey.shade700,
                  size: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }
}


