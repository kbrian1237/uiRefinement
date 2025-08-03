import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_button.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  // Settings state
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  bool _twoFactorEnabled = false;
  bool _autoLockEnabled = true;
  bool _dataUsageEnabled = false;
  bool _analyticsEnabled = true;
  bool _marketingEnabled = false;
  
  String _selectedLanguage = 'English';
  String _selectedCurrency = 'USD';
  String _selectedTheme = 'System';
  
  final List<String> _languages = ['English', 'Spanish', 'French', 'German', 'Chinese'];
  final List<String> _currencies = ['USD', 'EUR', 'GBP', 'JPY', 'CAD'];
  final List<String> _themes = ['System', 'Light', 'Dark'];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.longAnimation,
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveSettings,
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.mdSpacing),
            child: Column(
              children: [
                // Appearance Settings
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Appearance',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      // Theme Selection
                      _buildDropdownSetting(
                        context,
                        'Theme',
                        Icons.palette,
                        _selectedTheme,
                        _themes,
                        (value) {
                          setState(() {
                            _selectedTheme = value ?? _themes.first;
                          });
                        },
                      ),
                      
                      // Dark Mode Toggle
                      _buildSwitchSetting(
                        context,
                        'Dark Mode',
                        Icons.dark_mode,
                        'Enable dark theme',
                        _isDarkMode,
                        (value) {
                          setState(() {
                            _isDarkMode = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // Notifications Settings
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Notifications',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildSwitchSetting(
                        context,
                        'Push Notifications',
                        Icons.notifications,
                        'Receive push notifications',
                        _notificationsEnabled,
                        (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'Email Notifications',
                        Icons.email,
                        'Receive email notifications',
                        _notificationsEnabled,
                        (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'SMS Notifications',
                        Icons.sms,
                        'Receive SMS notifications',
                        false,
                        (value) {
                          // Handle SMS notifications
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // Security Settings
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Security',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildSwitchSetting(
                        context,
                        'Biometric Login',
                        Icons.fingerprint,
                        'Use fingerprint or face recognition',
                        _biometricEnabled,
                        (value) {
                          setState(() {
                            _biometricEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'Two-Factor Authentication',
                        Icons.security,
                        'Enable 2FA for enhanced security',
                        _twoFactorEnabled,
                        (value) {
                          setState(() {
                            _twoFactorEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'Auto Lock',
                        Icons.lock_clock,
                        'Automatically lock app when inactive',
                        _autoLockEnabled,
                        (value) {
                          setState(() {
                            _autoLockEnabled = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // Regional Settings
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Regional',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildDropdownSetting(
                        context,
                        'Language',
                        Icons.language,
                        _selectedLanguage,
                        _languages,
                        (value) {
                          setState(() {
                            _selectedLanguage = value ?? _languages.first;
                          });
                        },
                      ),
                      
                      _buildDropdownSetting(
                        context,
                        'Currency',
                        Icons.attach_money,
                        _selectedCurrency,
                        _currencies,
                        (value) {
                          setState(() {
                            _selectedCurrency = value ?? _currencies.first;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // Privacy Settings
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Privacy & Data',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildSwitchSetting(
                        context,
                        'Data Usage',
                        Icons.data_usage,
                        'Allow data collection for app improvement',
                        _dataUsageEnabled,
                        (value) {
                          setState(() {
                            _dataUsageEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'Analytics',
                        Icons.analytics,
                        'Share usage analytics',
                        _analyticsEnabled,
                        (value) {
                          setState(() {
                            _analyticsEnabled = value;
                          });
                        },
                      ),
                      
                      _buildSwitchSetting(
                        context,
                        'Marketing',
                        Icons.campaign,
                        'Receive marketing communications',
                        _marketingEnabled,
                        (value) {
                          setState(() {
                            _marketingEnabled = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // App Information
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'App Information',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildInfoTile(
                        context,
                        'Version',
                        Icons.info,
                        AppConstants.appVersion,
                      ),
                      
                      _buildInfoTile(
                        context,
                        'Build Number',
                        Icons.build,
                        '1.0.0+1',
                      ),
                      
                      _buildInfoTile(
                        context,
                        'Last Updated',
                        Icons.update,
                        'December 2024',
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
                
                // Actions
                CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Actions',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      _buildActionTile(
                        context,
                        'Clear Cache',
                        Icons.clear_all,
                        () => _showClearCacheDialog(context),
                      ),
                      
                      _buildActionTile(
                        context,
                        'Reset Settings',
                        Icons.restore,
                        () => _showResetSettingsDialog(context),
                      ),
                      
                      _buildActionTile(
                        context,
                        'Export Settings',
                        Icons.download,
                        () => _showExportSettingsDialog(context),
                      ),
                      
                      _buildActionTile(
                        context,
                        'About',
                        Icons.info_outline,
                        () => _showAboutDialog(context),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppConstants.xlSpacing),
                
                // Save Button
                CustomButton(
                  text: 'Save Settings',
                  icon: Icons.save,
                  onPressed: _saveSettings,
                ),
                
                const SizedBox(height: AppConstants.lgSpacing),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchSetting(
    BuildContext context,
    String title,
    IconData icon,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    final theme = Theme.of(context);
    
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildDropdownSetting(
    BuildContext context,
    String title,
    IconData icon,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    final theme = Theme.of(context);
    
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title),
      trailing: DropdownButton<String>(
        value: value,
        onChanged: onChanged,
        items: options.map((option) => DropdownMenuItem(
          value: option,
          child: Text(option),
        )).toList(),
      ),
    );
  }

  Widget _buildInfoTile(
    BuildContext context,
    String title,
    IconData icon,
    String value,
  ) {
    final theme = Theme.of(context);
    
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title),
      trailing: Text(
        value,
        style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ),
    );
  }

  Widget _buildActionTile(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    
    return ListTile(
      leading: Icon(icon, color: theme.colorScheme.primary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _saveSettings() async {
    // Simulate saving settings
    await Future.delayed(const Duration(seconds: 1));
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppConstants.settingsSaved),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.mdRadius),
          ),
        ),
      );
    }
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cache'),
        content: const Text('This will clear all cached data. The app may take longer to load next time.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Clear',
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cache cleared successfully')),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showResetSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Settings'),
        content: const Text('This will reset all settings to their default values. This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Reset',
            type: ButtonType.outline,
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isDarkMode = false;
                _notificationsEnabled = true;
                _biometricEnabled = false;
                _twoFactorEnabled = false;
                _autoLockEnabled = true;
                _dataUsageEnabled = false;
                _analyticsEnabled = true;
                _marketingEnabled = false;
                _selectedLanguage = 'English';
                _selectedCurrency = 'USD';
                _selectedTheme = 'System';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings reset to default')),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showExportSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Settings'),
        content: const Text('Export your current settings to a file.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Export',
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings exported successfully')),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${AppConstants.appName} v${AppConstants.appVersion}'),
            const SizedBox(height: AppConstants.smSpacing),
            const Text('A modern banking app with refined UI and excellent user experience.'),
            const SizedBox(height: AppConstants.mdSpacing),
            const Text('© 2024 UI Refinement Team'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
} 