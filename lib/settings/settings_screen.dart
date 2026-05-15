import 'package:flutter/material.dart';
import 'settings_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsController _controller = SettingsController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0052CC)),
          onPressed: () => _controller.navigateBack(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Color(0xFF0052CC)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=alex_t'),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alex Thompson',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                          ),
                          Text(
                            'Senior Product Strategist',
                            style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Edit', style: TextStyle(color: Color(0xFF0052CC), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              _buildSectionTitle('ACCOUNT'),
              _buildSettingsCard([
                _buildSettingsTile(Icons.person_outline, 'Personal Information', showChevron: true),
                const Divider(height: 1, indent: 56),
                _buildSettingsTile(Icons.lock_outline, 'Change Password', showChevron: true),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('NOTIFICATIONS'),
              _buildSettingsCard([
                _buildSettingsTile(
                  Icons.notifications_none_rounded,
                  'Push Notifications',
                  trailing: Switch(
                    value: _controller.pushNotifications,
                    onChanged: (val) => setState(() => _controller.pushNotifications = val),
                    activeThumbColor: const Color(0xFF0052CC),
                    activeTrackColor: const Color(0xFF0052CC).withValues(alpha: 0.5),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _buildSettingsTile(
                  Icons.email_outlined,
                  'Email Alerts',
                  trailing: Switch(
                    value: _controller.emailAlerts,
                    onChanged: (val) => setState(() => _controller.emailAlerts = val),
                    activeThumbColor: const Color(0xFF0052CC),
                    activeTrackColor: const Color(0xFF0052CC).withValues(alpha: 0.5),
                  ),
                ),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('SECURITY'),
              _buildSettingsCard([
                _buildSettingsTile(
                  Icons.fingerprint_rounded,
                  'Enable Touch ID',
                  trailing: Switch(
                    value: _controller.touchId,
                    onChanged: (val) => setState(() => _controller.touchId = val),
                    activeThumbColor: const Color(0xFF0052CC),
                    activeTrackColor: const Color(0xFF0052CC).withValues(alpha: 0.5),
                  ),
                ),
                const Divider(height: 1, indent: 56),
                _buildSettingsTile(
                  Icons.shield_outlined,
                  'Two-Factor Authentication',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0E7FF),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text('Active', style: TextStyle(color: Color(0xFF0052CC), fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('APP PREFERENCES'),
              _buildSettingsCard([
                _buildSettingsTile(
                  Icons.language_rounded,
                  'Language',
                  trailingText: 'English (US)',
                  showChevron: true,
                ),
                const Divider(height: 1, indent: 56),
                _buildSettingsTile(
                  Icons.dark_mode_outlined,
                  'Theme',
                  trailingText: 'System',
                  showChevron: true,
                ),
              ]),

              const SizedBox(height: 24),
              _buildSectionTitle('HELP & SUPPORT'),
              _buildSettingsCard([
                _buildSettingsTile(Icons.help_outline_rounded, 'Contact Us', showChevron: true),
                const Divider(height: 1, indent: 56),
                _buildSettingsTile(Icons.info_outline_rounded, 'FAQ', showChevron: true),
              ]),

              const SizedBox(height: 32),
              const Center(
                child: Column(
                  children: [
                    Text(
                      'CorePro Enterprise v4.2.0 (Build 1084)',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                    ),
                    Text(
                      '© 2024 CorePro Systems Inc.',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _controller.handleLogout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFF1F2),
                    foregroundColor: const Color(0xFFEF4444),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Sign Out', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 3,
        selectedItemColor: const Color(0xFF0052CC),
        unselectedItemColor: const Color(0xFF94A3B8),
        showUnselectedLabels: true,
        onTap: (index) {
          if (index == 0) {
            _controller.navigateToHome(context);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded), label: 'Analytics'),
          BottomNavigationBarItem(icon: Icon(Icons.description_outlined), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF0052CC)),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(16)),
        border: Border.fromBorderSide(BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, {Widget? trailing, String? trailingText, bool showChevron = false}) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF475569)),
      title: Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w500)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(trailingText, style: const TextStyle(color: Color(0xFF64748B), fontSize: 14)),
          if (trailing != null) trailing,
          if (showChevron)
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
            ),
        ],
      ),
    );
  }
}
