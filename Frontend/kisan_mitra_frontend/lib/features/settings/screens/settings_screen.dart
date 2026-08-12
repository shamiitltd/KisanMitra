import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String selectedLanguage = 'English';
  bool weatherAlerts = true;
  bool priceAlerts = true;
  bool voiceAssistant = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('App Settings & Profile', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Header Tile
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.surfaceBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppTheme.primary.withValues(alpha: 0.2),
                  child: const Text('GS', style: TextStyle(color: AppTheme.primary, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 14),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Gurpreet Singh', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 2),
                    Text('Ludhiana, Punjab • KCC Verified', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Language & Regional Settings', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildSettingsTile(
            title: 'App Language',
            subtitle: selectedLanguage,
            icon: Icons.language,
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: AppTheme.surface,
                builder: (ctx) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: ['English', 'हिंदी (Hindi)', 'ਪੰਜਾਬੀ (Punjabi)'].map((lang) {
                    return ListTile(
                      title: Text(lang, style: const TextStyle(color: Colors.white)),
                      onTap: () {
                        setState(() => selectedLanguage = lang.split(' ')[0]);
                        Navigator.pop(ctx);
                      },
                    );
                  }).toList(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          const Text('Notifications & Alerts', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildSwitchTile(
            title: 'Severe Weather Advisories',
            value: weatherAlerts,
            onChanged: (val) => setState(() => weatherAlerts = val),
            icon: Icons.thunderstorm,
          ),
          _buildSwitchTile(
            title: 'Mandi Price Spikes Alert',
            value: priceAlerts,
            onChanged: (val) => setState(() => priceAlerts = val),
            icon: Icons.trending_up,
          ),
          _buildSwitchTile(
            title: 'Voice Assistant Prompts',
            value: voiceAssistant,
            onChanged: (val) => setState(() => voiceAssistant = val),
            icon: Icons.mic,
          ),
          const SizedBox(height: 20),

          const Text('Support & Info', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildSettingsTile(
            title: 'Helpline & Krishi Vigyan Kendra',
            subtitle: '1800-180-1551 (Toll-Free)',
            icon: Icons.support_agent,
            onTap: () {},
          ),
          _buildSettingsTile(
            title: 'About KisanMitra Platform',
            subtitle: 'Version 1.0.0 (Smart Agriculture Engine)',
            icon: Icons.info_outline,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({required String title, required String subtitle, required IconData icon, required VoidCallback onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.textMuted),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile({required String title, required bool value, required ValueChanged<bool> onChanged, required IconData icon}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.surfaceBorder),
      ),
      child: SwitchListTile(
        secondary: Icon(icon, color: AppTheme.primary),
        title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        value: value,
        activeThumbColor: AppTheme.primary,
        onChanged: onChanged,
      ),
    );
  }
}
