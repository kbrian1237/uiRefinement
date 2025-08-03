import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_button.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  double _balance = 12500.00;
  List<Transaction> _recentTransactions = [];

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

    _loadMockData();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _loadMockData() {
    _recentTransactions = [
      Transaction(
        id: '1',
        title: 'Coffee Shop',
        amount: -4.50,
        date: DateTime.now().subtract(const Duration(hours: 2)),
        type: TransactionType.expense,
        icon: Icons.coffee,
      ),
      Transaction(
        id: '2',
        title: 'Salary Deposit',
        amount: 2500.00,
        date: DateTime.now().subtract(const Duration(days: 1)),
        type: TransactionType.income,
        icon: Icons.account_balance,
      ),
      Transaction(
        id: '3',
        title: 'Grocery Store',
        amount: -85.30,
        date: DateTime.now().subtract(const Duration(days: 2)),
        type: TransactionType.expense,
        icon: Icons.shopping_cart,
      ),
      Transaction(
        id: '4',
        title: 'Freelance Payment',
        amount: 500.00,
        date: DateTime.now().subtract(const Duration(days: 3)),
        type: TransactionType.income,
        icon: Icons.work,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 120,
                  floating: false,
                  pinned: true,
                  backgroundColor: theme.scaffoldBackgroundColor,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      'Welcome back!',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    titlePadding: const EdgeInsets.only(
                      left: AppConstants.lgSpacing,
                      bottom: AppConstants.mdSpacing,
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined),
                      onPressed: () {
                        _showNotification(context);
                      },
                    ),
                    const SizedBox(width: AppConstants.smSpacing),
                  ],
                ),
                
                // Content
                SliverPadding(
                  padding: const EdgeInsets.all(AppConstants.mdSpacing),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Balance Card
                      CustomCard(
                        padding: const EdgeInsets.all(AppConstants.lgSpacing),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Balance',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                  ),
                                ),
                                Icon(
                                  Icons.account_balance_wallet,
                                  color: theme.colorScheme.primary,
                                  size: 24,
                                ),
                              ],
                            ),
                            const SizedBox(height: AppConstants.smSpacing),
                            Text(
                              '\$${_balance.toStringAsFixed(2)}',
                              style: theme.textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: AppConstants.mdSpacing),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    text: 'Send Money',
                                    icon: Icons.send,
                                    onPressed: () {
                                      _showSendMoneyDialog(context);
                                    },
                                  ),
                                ),
                                const SizedBox(width: AppConstants.mdSpacing),
                                Expanded(
                                  child: CustomButton(
                                    text: 'Request',
                                    type: ButtonType.outline,
                                    icon: Icons.request_quote,
                                    onPressed: () {
                                      _showRequestMoneyDialog(context);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      // Quick Actions
                      Text(
                        'Quick Actions',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppConstants.mdSpacing),
                      
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionCard(
                              context,
                              'Transfer',
                              Icons.swap_horiz,
                              Colors.blue,
                              () => _showTransferDialog(context),
                            ),
                          ),
                          const SizedBox(width: AppConstants.mdSpacing),
                          Expanded(
                            child: _buildQuickActionCard(
                              context,
                              'Pay Bills',
                              Icons.receipt_long,
                              Colors.orange,
                              () => _showPayBillsDialog(context),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: AppConstants.mdSpacing),
                      
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickActionCard(
                              context,
                              'Invest',
                              Icons.trending_up,
                              Colors.green,
                              () => _showInvestDialog(context),
                            ),
                          ),
                          const SizedBox(width: AppConstants.mdSpacing),
                          Expanded(
                            child: _buildQuickActionCard(
                              context,
                              'More',
                              Icons.more_horiz,
                              Colors.purple,
                              () => _showMoreOptionsDialog(context),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: AppConstants.lgSpacing),
                      
                      // Recent Transactions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Recent Transactions',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              _showAllTransactions(context);
                            },
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: AppConstants.mdSpacing),
                      
                      ..._recentTransactions.map((transaction) => 
                        _buildTransactionTile(context, transaction),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    
    return CustomCard(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppConstants.mdSpacing),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppConstants.mdRadius),
            ),
            child: Icon(
              icon,
              color: color,
              size: 32,
            ),
          ),
          const SizedBox(height: AppConstants.smSpacing),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionTile(BuildContext context, Transaction transaction) {
    final theme = Theme.of(context);
    final isExpense = transaction.type == TransactionType.expense;
    
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppConstants.smSpacing),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(AppConstants.smSpacing),
          decoration: BoxDecoration(
            color: (isExpense ? Colors.red : Colors.green).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppConstants.smRadius),
          ),
          child: Icon(
            transaction.icon,
            color: isExpense ? Colors.red : Colors.green,
            size: 20,
          ),
        ),
        title: Text(
          transaction.title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          _formatDate(transaction.date),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        trailing: Text(
          '${isExpense ? '-' : '+'}\$${transaction.amount.abs().toStringAsFixed(2)}',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isExpense ? Colors.red : Colors.green,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  void _showNotification(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('No new notifications'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.mdRadius),
        ),
      ),
    );
  }

  void _showSendMoneyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Money'),
        content: const Text('This feature will be implemented in the Transfer screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRequestMoneyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Request Money'),
        content: const Text('This feature will be implemented in the Transfer screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showTransferDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer'),
        content: const Text('This feature will be implemented in the Transfer screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showPayBillsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pay Bills'),
        content: const Text('This feature will be implemented in the Transfer screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showInvestDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Invest'),
        content: const Text('This feature will be implemented in the Transfer screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showMoreOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('More Options'),
        content: const Text('This feature will be implemented in the Settings screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showAllTransactions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('All Transactions'),
        content: const Text('This feature will show all transaction history.'),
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

class Transaction {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final IconData icon;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
    required this.icon,
  });
}

enum TransactionType { income, expense } 