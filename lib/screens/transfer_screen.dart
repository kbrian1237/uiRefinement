import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../utils/constants.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  final _formKey = GlobalKey<FormBuilderState>();
  bool _isLoading = false;
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  // These fields are used in the dropdown widgets
  String _selectedBank = 'Chase Bank';
  String _selectedAccountType = 'Checking';
  
  final List<String> _banks = [
    'Chase Bank',
    'Bank of America',
    'Wells Fargo',
    'Citibank',
    'US Bank',
  ];
  
  final List<String> _accountTypes = [
    'Checking',
    'Savings',
    'Business',
  ];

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
        title: const Text('Transfer Money'),
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.mdSpacing),
            child: FormBuilder(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Transfer Type Selection
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Transfer Type',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppConstants.mdSpacing),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTransferTypeCard(
                                context,
                                'Bank Transfer',
                                Icons.account_balance,
                                Colors.blue,
                                true,
                              ),
                            ),
                            const SizedBox(width: AppConstants.mdSpacing),
                            Expanded(
                              child: _buildTransferTypeCard(
                                context,
                                'Mobile Payment',
                                Icons.phone_android,
                                Colors.green,
                                false,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Recipient Information
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recipient Information',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        CustomTextField(
                          label: 'Recipient Name',
                          hint: 'Enter full name',
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            FormBuilderValidators.minLength(2, errorText: 'Name must be at least 2 characters'),
                          ]),
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Email Address',
                          hint: 'Enter email address',
                          keyboardType: TextInputType.emailAddress,
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            FormBuilderValidators.email(errorText: AppConstants.invalidEmail),
                          ]),
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Phone Number',
                          hint: 'Enter phone number',
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            FormBuilderValidators.minLength(10, errorText: AppConstants.invalidPhone),
                          ]),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Bank Information
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bank Information',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        // Bank Selection
                        FormBuilderDropdown<String>(
                          name: 'bank',
                          decoration: InputDecoration(
                            labelText: 'Select Bank',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppConstants.mdRadius),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.mdSpacing,
                              vertical: AppConstants.mdSpacing,
                            ),
                          ),
                          validator: FormBuilderValidators.required(errorText: AppConstants.requiredField),
                          items: _banks.map((bank) => DropdownMenuItem(
                            value: bank,
                            child: Text(bank),
                          )).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedBank = value ?? _banks.first;
                            });
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        // Account Type Selection
                        FormBuilderDropdown<String>(
                          name: 'accountType',
                          decoration: InputDecoration(
                            labelText: 'Account Type',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppConstants.mdRadius),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.mdSpacing,
                              vertical: AppConstants.mdSpacing,
                            ),
                          ),
                          validator: FormBuilderValidators.required(errorText: AppConstants.requiredField),
                          items: _accountTypes.map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type),
                          )).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedAccountType = value ?? _accountTypes.first;
                            });
                          },
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Account Number',
                          hint: 'Enter account number',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(17),
                          ],
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            FormBuilderValidators.minLength(8, errorText: 'Account number must be at least 8 digits'),
                          ]),
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Routing Number',
                          hint: 'Enter routing number',
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(9),
                          ],
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            FormBuilderValidators.minLength(9, errorText: 'Routing number must be 9 digits'),
                          ]),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Transfer Amount
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Transfer Amount',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        CustomTextField(
                          label: 'Amount',
                          hint: '0.00',
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                          ],
                          validator: FormBuilderValidators.compose([
                            FormBuilderValidators.required(errorText: AppConstants.requiredField),
                            (value) {
                              if (value != null && double.tryParse(value) != null) {
                                final amount = double.parse(value);
                                if (amount <= 0) {
                                  return 'Amount must be greater than 0';
                                }
                                if (amount > 10000) {
                                  return 'Amount cannot exceed \$10,000';
                                }
                              }
                              return null;
                            },
                          ]),
                        ),
                        
                        const SizedBox(height: AppConstants.mdSpacing),
                        
                        CustomTextField(
                          label: 'Description (Optional)',
                          hint: 'Enter transfer description',
                          maxLines: 3,
                          maxLength: 100,
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                  
                  // Settings
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Transfer Settings',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppConstants.lgSpacing),
                        
                        // Dark Mode Toggle
                        ListTile(
                          leading: const Icon(Icons.dark_mode),
                          title: const Text('Dark Mode'),
                          subtitle: const Text('Enable dark theme'),
                          trailing: Switch(
                            value: _isDarkMode,
                            onChanged: (value) {
                              setState(() {
                                _isDarkMode = value;
                              });
                            },
                          ),
                        ),
                        
                        // Notifications Toggle
                        ListTile(
                          leading: const Icon(Icons.notifications),
                          title: const Text('Notifications'),
                          subtitle: const Text('Receive transfer notifications'),
                          trailing: Switch(
                            value: _notificationsEnabled,
                            onChanged: (value) {
                              setState(() {
                                _notificationsEnabled = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppConstants.xlSpacing),
                  
                  // Submit Button
                  CustomButton(
                    text: 'Complete Transfer',
                    icon: Icons.send,
                    isLoading: _isLoading,
                    onPressed: _handleTransfer,
                  ),
                  
                  const SizedBox(height: AppConstants.lgSpacing),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransferTypeCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: () {
        // Handle transfer type selection
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Selected: $title'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.mdRadius),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(AppConstants.mdSpacing),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : theme.cardColor,
          border: Border.all(
            color: isSelected ? color : theme.colorScheme.outline,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppConstants.mdRadius),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? color : theme.colorScheme.onSurface.withValues(alpha: 0.6),
              size: 32,
            ),
            const SizedBox(height: AppConstants.smSpacing),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? color : theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _handleTransfer() async {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        _showSuccessDialog();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill all required fields correctly'),
          backgroundColor: Theme.of(context).colorScheme.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.mdRadius),
          ),
        ),
      );
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 28,
            ),
            const SizedBox(width: AppConstants.smSpacing),
            const Text('Success!'),
          ],
        ),
        content: const Text(AppConstants.transferSuccess),
        actions: [
          CustomButton(
            text: 'OK',
            onPressed: () {
              Navigator.pop(context);
              _formKey.currentState?.reset();
            },
          ),
        ],
      ),
    );
  }
} 