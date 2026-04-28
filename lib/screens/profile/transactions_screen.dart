import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/transaction_model.dart';
import '../../services/transaction_service.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  List<TransactionModel> _transactions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    final txns = await TransactionService.getUserTransactions();
    if (mounted) {
      setState(() {
        _transactions = txns;
        _isLoading = false;
      });
    }
  }

  String _formatDate(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 12),
                  Text('Transaction History', style: AppTextStyles.headlineLarge),
                ],
              ),
            ),
            Expanded(
              child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue))
                : _transactions.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long_outlined, size: 64, color: AppColors.textSecondary.withOpacity(0.4)),
                          const SizedBox(height: 12),
                          Text('No transactions yet', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _transactions.length,
                      itemBuilder: (_, i) {
                        final txn = _transactions[i];
                        final isFailed = txn.status == 'Failed';

                        Color statusColor = AppColors.primaryBlue;
                        if (isFailed) statusColor = Colors.red;
                        else if (txn.isCredit) statusColor = Colors.green;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12)],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isFailed ? Colors.red.withOpacity(0.1) : (txn.isCredit ? Colors.green.withOpacity(0.1) : AppColors.primaryBlue.withOpacity(0.1)),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isFailed ? Icons.error_outline : (txn.isCredit ? Icons.arrow_downward : Icons.arrow_upward),
                                  color: statusColor,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(txn.title, style: AppTextStyles.titleMedium),
                                    const SizedBox(height: 4),
                                    Text('${_formatDate(txn.date)}  •  ID: ${txn.id.length >= 8 ? txn.id.substring(0, 8) : txn.id}', style: AppTextStyles.bodySmall),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: statusColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(txn.status, style: TextStyle(fontSize: 10, color: statusColor, fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${txn.isCredit ? '+' : '-'}৳${txn.amount.toInt()}',
                                style: AppTextStyles.titleMedium.copyWith(
                                  color: isFailed ? Colors.grey : (txn.isCredit ? Colors.green : Colors.black87),
                                  decoration: isFailed ? TextDecoration.lineThrough : null,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
