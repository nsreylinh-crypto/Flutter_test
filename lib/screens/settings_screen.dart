import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDark;
  final Function(bool) onToggleTheme;

  const SettingsScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _emailOffers = false;
  String _selectedLanguage = 'English (US)';
  String _selectedCurrency = 'USD (\$)';

  final List<String> _languages = [
    'English (US)',
    'Khmer (ខ្មែរ)',
    'Français',
    '中文',
  ];

  final List<String> _currencies = [
    'USD (\$)',
    'KHR (៛)',
    'EUR (€)',
    'GBP (£)',
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _notifications = prefs.getBool('setting_notifications') ?? true;
      _emailOffers = prefs.getBool('setting_email_offers') ?? false;
      _selectedLanguage = prefs.getString('setting_language') ?? 'English (US)';
      _selectedCurrency = prefs.getString('setting_currency') ?? 'USD (\$)';
    });
  }

  Future<void> _updateBool(String key, bool val, Function(bool) updater) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, val);
    setState(() => updater(val));
  }

  void _showSelectionModal({
    required String title,
    required List<String> options,
    required String currentSelection,
    required Function(String) onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                ...options.map((option) {
                  final isSelected = option == currentSelection;
                  return ListTile(
                    title: Text(
                      option,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : null,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check_circle_rounded,
                            color: Theme.of(context).colorScheme.primary)
                        : null,
                    onTap: () {
                      onSelected(option);
                      Navigator.pop(ctx);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _clearAppData() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear Local Data'),
        content: const Text(
          'This will reset your local saved login, preferences, and temporary cache. Continue?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('App data cleared successfully')),
      );
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8, top: 18),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          children: [
            _buildSectionHeader('Appearance & Display'),
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Dark Mode', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Switch between light and dark visual themes'),
                    value: widget.isDark,
                    onChanged: widget.onToggleTheme,
                    secondary: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.dark_mode_outlined, color: primaryColor),
                    ),
                  ),
                ],
              ),
            ),

            _buildSectionHeader('Notifications'),
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Push Notifications', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Delivery status and instant purchase updates'),
                    value: _notifications,
                    onChanged: (val) => _updateBool('setting_notifications', val, (v) => _notifications = v),
                    secondary: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.notifications_outlined, color: primaryColor),
                    ),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Promotional Emails', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Exclusive discounts and seasonal offers'),
                    value: _emailOffers,
                    onChanged: (val) => _updateBool('setting_email_offers', val, (v) => _emailOffers = v),
                    secondary: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.local_offer_outlined, color: primaryColor),
                    ),
                  ),
                ],
              ),
            ),

            _buildSectionHeader('Regional Preferences'),
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.language_outlined, color: primaryColor),
                    ),
                    title: const Text('Language', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(_selectedLanguage),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      _showSelectionModal(
                        title: 'Select Language',
                        options: _languages,
                        currentSelection: _selectedLanguage,
                        onSelected: (val) async {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString('setting_language', val);
                          setState(() => _selectedLanguage = val);
                        },
                      );
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.attach_money_outlined, color: primaryColor),
                    ),
                    title: const Text('Currency', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(_selectedCurrency),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      _showSelectionModal(
                        title: 'Select Currency',
                        options: _currencies,
                        currentSelection: _selectedCurrency,
                        onSelected: (val) async {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setString('setting_currency', val);
                          setState(() => _selectedCurrency = val);
                        },
                      );
                    },
                  ),
                ],
              ),
            ),

            _buildSectionHeader('Security & Storage'),
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.redAccent),
                ),
                title: const Text(
                  'Clear App Cache & Data',
                  style: TextStyle(fontWeight: FontWeight.w600, color: Colors.redAccent),
                ),
                subtitle: const Text('Erase saved login credentials and offline preferences'),
                onTap: _clearAppData,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'AURA BG Store v1.0.0',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}