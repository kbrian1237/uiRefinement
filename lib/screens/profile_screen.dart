import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  bool _isLoading = false;
  
  // Mock user data
  String _userName = 'John Doe';
  String _userEmail = 'john.doe@example.com';
  String _userPhone = '+1 (555) 123-4567';
  String _userAddress = '123 Main St, New York, NY 10001';
  String _userBio = 'Software developer passionate about creating amazing user experiences.';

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
        title: const Text('Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.close : Icons.edit),
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
              if (!_isEditing) {
                _formKey.currentState?.reset();
              }
            },
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.mdSpacing),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Header
                  CustomCard(
                    child: Column(
                      children: [
                        // Profile Picture
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                              child: Icon(
                                Icons.person,
                                size: 50,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            if (_isEditing)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(AppConstants.xsSpacing),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: theme.colorScheme.onPrimary,
                                    size: 20,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        Text(
                          _userName,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        Text(
                          _userEmail,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatItem(context, 'Transactions', '156'),
                            _buildStatItem(context, 'Balance', '\$12,500'),
                            _buildStatItem(context, 'Cards', '3'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Personal Information
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Personal Information',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (_isEditing)
                              CustomButton(
                                text: 'Save',
                                type: ButtonType.text,
                                isLoading: _isLoading,
                                onPressed: _handleSaveProfile,
                              ),
                          ],
                        ),
                        
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        CustomTextField(
                          label: 'Full Name',
                          initialValue: _userName,
                          enabled: _isEditing,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppConstants.requiredField;
                            }
                            return null;
                          },
                          onChanged: (value) {
                            if (_isEditing) {
                              setState(() {
                                _userName = value;
                              });
                            }
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Email Address',
                          initialValue: _userEmail,
                          enabled: _isEditing,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppConstants.requiredField;
                            }
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                              return AppConstants.invalidEmail;
                            }
                            return null;
                          },
                          onChanged: (value) {
                            if (_isEditing) {
                              setState(() {
                                _userEmail = value;
                              });
                            }
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Phone Number',
                          initialValue: _userPhone,
                          enabled: _isEditing,
                          keyboardType: TextInputType.phone,
                          onChanged: (value) {
                            if (_isEditing) {
                              setState(() {
                                _userPhone = value;
                              });
                            }
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Address',
                          initialValue: _userAddress,
                          enabled: _isEditing,
                          maxLines: 2,
                          onChanged: (value) {
                            if (_isEditing) {
                              setState(() {
                                _userAddress = value;
                              });
                            }
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Bio',
                          initialValue: _userBio,
                          enabled: _isEditing,
                          maxLines: 3,
                          maxLength: 200,
                          onChanged: (value) {
                            if (_isEditing) {
                              setState(() {
                                _userBio = value;
                              });
                            }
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
                          'Security Settings',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        _buildSettingTile(
                          context,
                          'Change Password',
                          Icons.lock_outline,
                          () => _showChangePasswordDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Two-Factor Authentication',
                          Icons.security,
                          () => _showTwoFactorDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Biometric Login',
                          Icons.fingerprint,
                          () => _showBiometricDialog(context),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Preferences
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Preferences',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        _buildSettingTile(
                          context,
                          'Notifications',
                          Icons.notifications_outlined,
                          () => _showNotificationsDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Language',
                          Icons.language,
                          () => _showLanguageDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Currency',
                          Icons.attach_money,
                          () => _showCurrencyDialog(context),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Account Actions
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Account Actions',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        _buildSettingTile(
                          context,
                          'Export Data',
                          Icons.download,
                          () => _showExportDataDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Privacy Policy',
                          Icons.privacy_tip_outlined,
                          () => _showPrivacyPolicyDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Terms of Service',
                          Icons.description_outlined,
                          () => _showTermsDialog(context),
                        ),
                        
                        _buildSettingTile(
                          context,
                          'Delete Account',
                          Icons.delete_forever,
                          () => _showDeleteAccountDialog(context),
                          isDestructive: true,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.xlSpacing),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    final theme = Theme.of(context);
    
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : theme.colorScheme.primary,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : theme.colorScheme.onSurface,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _handleSaveProfile() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      setState(() {
        _isLoading = false;
        _isEditing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(AppConstants.profileUpdated),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.mdRadius),
            ),
          ),
        );
      }
    }
  }

  void _showChangePasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: const Text('This feature will allow you to change your password securely.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Continue',
            onPressed: () {
              Navigator.pop(context);
              // Implement password change logic
            },
          ),
        ],
      ),
    );
  }

  void _showTwoFactorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Two-Factor Authentication'),
        content: const Text('Enable two-factor authentication for enhanced security.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Enable',
            onPressed: () {
              Navigator.pop(context);
              // Implement 2FA logic
            },
          ),
        ],
      ),
    );
  }

  void _showBiometricDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Biometric Login'),
        content: const Text('Use fingerprint or face recognition to log in quickly.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Enable',
            onPressed: () {
              Navigator.pop(context);
              // Implement biometric logic
            },
          ),
        ],
      ),
    );
  }

  void _showNotificationsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notifications'),
        content: const Text('Configure your notification preferences.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Language'),
        content: const Text('Select your preferred language.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Currency'),
        content: const Text('Select your preferred currency.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showExportDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Data'),
        content: const Text('Export your account data in various formats.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Export',
            onPressed: () {
              Navigator.pop(context);
              // Implement export logic
            },
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const Text('Read our privacy policy to understand how we protect your data.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showTermsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terms of Service'),
        content: const Text('Read our terms of service to understand your rights and obligations.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CustomButton(
            text: 'Delete',
            type: ButtonType.outline,
            onPressed: () {
              Navigator.pop(context);
              // Implement account deletion logic
            },
          ),
        ],
      ),
    );
  }
} 