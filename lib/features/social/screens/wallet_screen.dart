import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/player_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/animated_cyber_background.dart';
import '../../../shared/widgets/loading_indicator.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../../wallet/widgets/payment_validation_widget.dart';
import 'profile_screen.dart';
import '../../game/screens/scenarios_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/payment_profile_dialog.dart';
import '../widgets/payment_method_selector.dart';
import '../../wallet/widgets/withdrawal_method_selector.dart';
import '../../wallet/screens/transaction_history_screen.dart';
import '../../wallet/models/clover_plan.dart';
import '../../wallet/services/clover_plan_service.dart';
import '../../wallet/widgets/clover_plan_card.dart';
import '../../wallet/models/withdrawal_plan.dart';
import '../../wallet/services/withdrawal_plan_service.dart';
import '../../../core/services/app_config_service.dart';
import '../../wallet/models/transaction_item.dart';
import '../../wallet/repositories/transaction_repository.dart';
import '../../wallet/widgets/transaction_card.dart';
import '../../wallet/providers/payment_method_provider.dart';
import '../../../core/services/stripe_service.dart';
import '../../../shared/widgets/coin_image.dart';

class WalletScreen extends StatefulWidget {
  final bool hideScaffold;
  const WalletScreen({super.key, this.hideScaffold = false});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final TextEditingController _amountController = TextEditingController();
  bool _isLoading = false;
  
  // Stripe Connect State

  // Recharge availability (null = still loading)
  bool? _rechargeEnabled;
  late final AppConfigService _appConfigService;

  // History State
  final ITransactionRepository _transactionRepository =
      SupabaseTransactionRepository();
  List<TransactionItem> _recentTransactions = [];
  bool _isLoadingHistory = true;

  @override
  void initState() {
    super.initState();
    _appConfigService = AppConfigService(
      supabaseClient: Supabase.instance.client,
    );
    _loadRechargeFlag();
    _loadRecentTransactions();
    _loadPaymentMethods();
  }

  Future<void> _loadRechargeFlag() async {
    final enabled = await _appConfigService.isRechargeEnabled();
    if (mounted) setState(() => _rechargeEnabled = enabled);
  }

  Future<void> _loadPaymentMethods() async {
    final userId = Provider.of<PlayerProvider>(context, listen: false)
        .currentPlayer
        ?.userId;
    if (userId != null) {
      await Provider.of<PaymentMethodProvider>(context, listen: false)
          .loadMethods(userId);
    }
  }

  Future<void> _loadRecentTransactions() async {
    setState(() => _isLoadingHistory = true);
    try {
      final txs = await _transactionRepository.getMyTransactions(limit: 5);
      if (mounted) {
        setState(() {
          _recentTransactions = txs;
        });
      }
    } catch (e) {
      debugPrint("Error loading transaction history: $e");
    } finally {
      if (mounted) {
        setState(() => _isLoadingHistory = false);
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playerProvider = Provider.of<PlayerProvider>(context);
    // Logic for background image (dynamic) - to match TransactionHistory
    final isDayNightMode = playerProvider.isDarkMode;
    // FORCED TO TRUE: Always use dark mode aesthetic in the wallet section
    final player = playerProvider.currentPlayer;
    final cloverBalance = player?.clovers ?? 0;

    final mainColumn = SafeArea(
      child: Column(
        children: [
          // Custom AppBar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
            child: SizedBox(
              height: 60,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back Button on the left
                  if (!widget.hideScaffold)
                    Positioned(
                      left: 0,
                      child: _CyberRingButton(
                        size: 40,
                        icon: Icons.arrow_back_ios_new_rounded,
                        onPressed: () => Navigator.pop(context),
                        color: AppTheme.accentGold,
                      ),
                    ),

                  // WALLET TITLE - Restored to center
                  Text(
                    AppLocalizations.of(context)!.wallet.toUpperCase(),
                    style: const TextStyle(
                      color: AppTheme.accentGold,
                      fontFamily: 'Orbitron',
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.0,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                final playerProvider =
                    Provider.of<PlayerProvider>(context, listen: false);
                await playerProvider.refreshProfile();
                await _loadRecentTransactions();
                await _loadRechargeFlag();
                await _loadPaymentMethods();
              },
              color: AppTheme.accentGold,
              backgroundColor: const Color(0xFF151517),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    // Balance Card with Custom Clover Icon - GLASSMORPISM STYLE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(34),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(34),
                            border: Border.all(
                              color: const Color(0xFF10B981).withValues(alpha: 0.6),
                              width: 1.5,
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: const Color(0xFF10B981).withValues(alpha: 0.2),
                                width: 1.0,
                              ),
                              color: const Color(0xFF10B981).withValues(alpha: 0.02),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.trebolesTitle,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 1.2,
                                        fontFamily: 'Orbitron',
                                      ),
                                    ),
                                    Flexible(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: Alignment.centerRight,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              cloverBalance.toString(),
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 42,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const CoinImage(
                                              size: 28,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: Opacity(
                            opacity: _isLoading ? 0.5 : 1.0,
                            child: _buildActionButton(
                              icon: _rechargeEnabled == false
                                  ? Icons.construction
                                  : Icons.add_circle_outline,
                              label: AppLocalizations.of(context)!.recharge,
                              color: _rechargeEnabled == false
                                  ? Colors.grey
                                  : AppTheme.accentGold,
                              onTap: _isLoading
                                  ? () {}
                                  : () {
                                      if (_rechargeEnabled == false) {
                                        _showRechargeMaintenance();
                                      } else {
                                        _showRechargeDialog();
                                      }
                                    },
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Opacity(
                            opacity: _isLoading ? 0.5 : 1.0,
                            child: _buildActionButton(
                              icon: Icons.remove_circle_outline,
                              label: AppLocalizations.of(context)!.withdraw,
                              color: AppTheme.secondaryPink,
                              onTap: _isLoading
                                  ? () {}
                                  : () => _showWithdrawDialog(),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Recent Transactions Section - PREVIOUS STYLE (DOUBLE BORDER)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppTheme.accentGold.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AppTheme.accentGold
                                            .withValues(alpha: 0.2)),
                                  ),
                                  child: const Icon(
                                    Icons.history,
                                    color: AppTheme.accentGold,
                                    size: 16,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  AppLocalizations.of(context)!.recentHistory,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Orbitron',
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const Spacer(),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      PageRouteBuilder(
                                        pageBuilder: (context, animation,
                                                secondaryAnimation) =>
                                            const TransactionHistoryScreen(),
                                        transitionsBuilder: (context, animation,
                                            secondaryAnimation, child) {
                                          return FadeTransition(
                                              opacity: animation, child: child);
                                        },
                                      ),
                                    ).then((_) => _loadRecentTransactions());
                                  },
                                  child: Text(
                                    AppLocalizations.of(context)!.viewAll,
                                    style: const TextStyle(
                                      color: AppTheme.accentGold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            if (_isLoadingHistory)
                              const Center(
                                  child: LoadingIndicator(fontSize: 14))
                            else if (_recentTransactions.isEmpty)
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 20.0),
                                  child: Text(
                                    AppLocalizations.of(context)!.noRecentTransactions,
                                    style: TextStyle(
                                        color: Colors.white38),
                                  ),
                                ),
                              )
                            else
                              ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _recentTransactions.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (context, index) {
                                  return TransactionCard(
                                    item: _recentTransactions[index],
                                    onResumePayment: _recentTransactions[index].canResumePayment
                                        ? () async {
                                            Navigator.push(
                                              context,
                                              PageRouteBuilder(
                                                pageBuilder: (context, animation, secondaryAnimation) => 
                                                    const TransactionHistoryScreen(),
                                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                                  return FadeTransition(opacity: animation, child: child);
                                                },
                                              ),
                                            ).then((_) => _loadRecentTransactions());
                                          }
                                        : null,
                                    onValidateMpay: _recentTransactions[index]
                                            .canValidateMpay
                                        ? () => _openMpayValidation(
                                            _recentTransactions[index])
                                        : null,
                                    onCancelOrder: _recentTransactions[index].canCancel
                                        ? () async {
                                            final confirm = await showDialog<bool>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                backgroundColor: AppTheme.cardBg,
                                                title: Text(AppLocalizations.of(context)!.cancelOrder, style: TextStyle(color: Colors.white)),
                                                content: Text(
                                                  AppLocalizations.of(context)!.cancelOrderConfirm,
                                                  style: TextStyle(color: Colors.white70),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () => Navigator.pop(context, false),
                                                    child: Text(AppLocalizations.of(context)!.no, style: const TextStyle(color: Colors.white54)),
                                                  ),
                                                  TextButton(
                                                    onPressed: () => Navigator.pop(context, true),
                                                    child: Text(AppLocalizations.of(context)!.yesCancel, style: const TextStyle(color: AppTheme.dangerRed)),
                                                  ),
                                                ],
                                              ),
                                            );
                                            
                                            if (confirm != true || !context.mounted) return;

                                            try {
                                              bool success;
                                              final currentItem = _recentTransactions[index];
                                              if (currentItem.canCancelWithdrawal) {
                                                LoadingOverlay.show(context, message: AppLocalizations.of(context)!.cancellingWithdrawal);
                                                success = await _transactionRepository.cancelWithdrawal(currentItem.id);
                                              } else {
                                                LoadingOverlay.show(context, message: AppLocalizations.of(context)!.cancellingOrder);
                                                success = await _transactionRepository.cancelOrder(currentItem.id);
                                              }
                                              
                                              if (context.mounted) LoadingOverlay.hide(context);
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text(success 
                                                      ? (currentItem.canCancelWithdrawal ? AppLocalizations.of(context)!.withdrawalCancelled : AppLocalizations.of(context)!.orderCancelled) 
                                                      : AppLocalizations.of(context)!.errorCancelling),
                                                    backgroundColor: success ? AppTheme.successGreen : AppTheme.dangerRed,
                                                  ),
                                                );
                                                // Refresh balance if withdrawal was cancelled
                                                if (success && currentItem.canCancelWithdrawal) {
                                                  Provider.of<PlayerProvider>(context, listen: false).refreshProfile();
                                                }
                                              }
                                            } catch (e) {
                                              debugPrint('Error in cancellation: $e');
                                              if (context.mounted) LoadingOverlay.hide(context);
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text('Error: $e'), backgroundColor: AppTheme.dangerRed),
                                                );
                                              }
                                            } finally {
                                              if (mounted) _loadRecentTransactions();
                                            }
                                          }
                                        : null,
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final content = Stack(
      children: [
        if (!widget.hideScaffold)
          Positioned.fill(
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                isDayNightMode
                    ? 'assets/images/fotogrupalnoche.png'
                    : 'assets/images/personajesgrupal.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        AnimatedCyberBackground(
          showBackgroundBase: false, // Match TransactionHistory
          showParticles: false, // Unified static look
          child: mainColumn,
        ),
      ],
    );

    if (widget.hideScaffold) return mainColumn;

    return Scaffold(
      backgroundColor: const Color(0xFF151517),
      extendBody: true,
      bottomNavigationBar: _buildBottomNavBar(),
      body: content,
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: color.withValues(alpha: 0.6),
                width: 1.5,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: color.withValues(alpha: 0.2),
                  width: 1.0,
                ),
                color: color.withValues(alpha: 0.02),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: color.withValues(alpha: 0.4)),
                    ),
                    child: Icon(icon, color: color, size: 16),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Orbitron',
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openMpayValidation(TransactionItem item) async {
    final bool? result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: PaymentValidationWidget(
            orderId: item.pagoOrderId!,
            amountVes: item.fiatAmountVes ?? item.fiatAmount,
          ),
        ),
      ),
    );

    if (result == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.paymentVerified),
          backgroundColor: AppTheme.successGreen,
        ),
      );
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        await Provider.of<PlayerProvider>(context, listen: false)
            .refreshProfile();
        await _loadRecentTransactions();
      }
    } else {
      if (mounted) _loadRecentTransactions();
    }
  }

  void _showRechargeMaintenance() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.construction, color: Colors.orange, size: 28),
            const SizedBox(width: 12),
            Text(
              AppLocalizations.of(context)!.underMaintenance,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Orbitron',
                fontSize: 16,
              ),
            ),
          ],
        ),
        content: Text(
          AppLocalizations.of(context)!.maintenanceMessage,
          style: const TextStyle(color: Colors.white70, height: 1.5),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(AppLocalizations.of(context)!.understood.toUpperCase()),
          ),
        ],
      ),
    );
  }

  void _showRechargeDialog() async {
    if (_isLoading) return; // Debounce prevention
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);

    // Refresh profile to ensure we have the latest DNI/Phone data from DB
    // This is critical to skip the form if data exists.
    LoadingOverlay.show(context);
    await playerProvider.refreshProfile();
    if (mounted) LoadingOverlay.hide(context);

    final player = playerProvider.currentPlayer;
    if (player == null || !mounted) return;

    // 1. Validate Profile
    if (!player.hasCompletePaymentProfile) {
      final bool? success = await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const PaymentProfileDialog());

      if (success != true) return; // User cancelled or failed
    }

    // 2. Select Method
    if (!mounted) return;

    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (ctx) =>
            PaymentMethodSelector(onMethodSelected: (methodId) async {
              Navigator.pop(ctx);

              // if (methodId == 'pago_movil') {
              //   LoadingOverlay.show(context);
              //   try {
              //     // Check if user has a payment method
              //     final methods = await Supabase.instance.client
              //         .from('user_payment_methods')
              //         .select('id')
              //         .eq('user_id', player.userId)
              //         .limit(1);

              //     if (!mounted) return;
              //     LoadingOverlay.hide(context);

              //     if (methods.isEmpty) {
              //       // Show Add Dialog
              //       final bool? success = await showDialog(
              //           context: context,
              //           barrierDismissible: false,
              //           builder: (_) => const AddPaymentMethodDialog());

              //       if (success == true) {
              //         _showPlanSelectorDialog();
              //       }
              //     } else {
              //       _showPlanSelectorDialog();
              //     }
              //   } catch (e) {
              //     if (mounted) setState(() => _isLoading = false);
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       SnackBar(content: Text('Error validando métodos: $e')),
              //     );
              //   }
              // } else if (methodId == 'stripe') {
               if (methodId == 'stripe') { // Stripe: show plan selector with card payment
                _showStripePlanSelectorDialog();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(AppLocalizations.of(context)!.paymentMethodNotAvailable)),
                );
              }
            }));
  }

  /// Shows a plan selector for Stripe (credit/debit card) payments.
  void _showStripePlanSelectorDialog() {
    String? selectedPlanId;

    // Get the player's existing stripe_customer_id to determine if they have a saved card
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
    final existingCustomerId = playerProvider.currentPlayer?.stripeCustomerId;
    final hasSavedCard = existingCustomerId != null && existingCustomerId.isNotEmpty;

    // Default: save card if they don't have one yet, or if they already do (keep it)
    // Users can toggle this off to pay without saving
    bool saveCard = true;

    final combinedFuture = Future.wait([
      CloverPlanService(supabaseClient: Supabase.instance.client)
          .fetchActivePlans(),
      Future.value(
          0.0), // No gateway fee for Stripe (fee is built into Stripe's pricing)
    ]);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: const Color(0xFF635BFF).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                    color: const Color(0xFF635BFF).withValues(alpha: 0.3), width: 1),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF151517),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: const Color(0xFF635BFF).withValues(alpha: 0.5),
                      width: 1.5),
                ),
                constraints: const BoxConstraints(maxWidth: 400),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Title
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF635BFF).withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.credit_card_rounded,
                                color: Color(0xFF635BFF), size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              AppLocalizations.of(context)!.payWithCard,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                fontFamily: 'Orbitron',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Visa, Mastercard, Amex',
                        style: TextStyle(color: Colors.white38, fontSize: 12),
                      ),
                      const SizedBox(height: 20),

                      Text(
                        AppLocalizations.of(context)!.selectPlan,
                        style: const TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 16),

                      FutureBuilder<List<dynamic>>(
                        future: combinedFuture,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SizedBox(
                              height: 150,
                              child: LoadingIndicator(),
                            );
                          }

                          if (snapshot.hasError) {
                            return Center(
                              child: Text(
                                'Error: ${snapshot.error}',
                                style: const TextStyle(
                                    color: Colors.redAccent, fontSize: 12),
                              ),
                            );
                          }

                          final plans =
                              (snapshot.data?[0] as List<CloverPlan>?) ?? [];
                          plans.sort((a, b) =>
                              a.cloversQuantity.compareTo(b.cloversQuantity));

                          Widget buildPlanItem(CloverPlan plan) {
                            return CloverPlanCard(
                              plan: plan,
                              isSelected: selectedPlanId == plan.id,
                              feePercentage:
                                  0.0, // No extra fee shown for Stripe
                              onTap: () {
                                setDialogState(() => selectedPlanId = plan.id);
                              },
                            );
                          }

                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (plans.length >= 3)
                                Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                            child: buildPlanItem(plans[0])),
                                        const SizedBox(width: 12),
                                        Expanded(
                                            child: buildPlanItem(plans[1])),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: 150,
                                          child: buildPlanItem(plans[2]),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              else
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 12,
                                  runSpacing: 12,
                                  children: plans
                                      .map((p) => SizedBox(
                                          width: 150, child: buildPlanItem(p)))
                                      .toList(),
                                ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // ── CARD SAVING SECTION ──────────────────────────────
                      if (hasSavedCard)
                        // User already has a saved card — show info banner
                        Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFF10B981).withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.credit_card_rounded,
                                  color: Color(0xFF10B981), size: 18),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  AppLocalizations.of(context)!.savedCardUsed,
                                  style: const TextStyle(
                                    color: Color(0xFF10B981),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setDialogState(() => saveCard = !saveCard);
                                },
                                child: Text(
                                  saveCard ? AppLocalizations.of(context)!.useAnother : AppLocalizations.of(context)!.useSaved,
                                  style: TextStyle(
                                    color: saveCard
                                        ? Colors.white54
                                        : const Color(0xFF10B981),
                                    fontSize: 11,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        // First time — let user choose to save card
                        InkWell(
                          onTap: () => setDialogState(() => saveCard = !saveCard),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Transform.scale(
                                  scale: 0.9,
                                  child: Checkbox(
                                    value: saveCard,
                                    onChanged: (val) =>
                                        setDialogState(() => saveCard = val ?? true),
                                    activeColor: const Color(0xFF635BFF),
                                    side: const BorderSide(color: Colors.white38),
                                    materialTapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!.saveCard,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        AppLocalizations.of(context)!.saveCardSub,
                                        style: const TextStyle(
                                          color: Colors.white38,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      // ─────────────────────────────────────────────────────

                      const SizedBox(height: 20),

                      // Actions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed:
                                _isLoading ? null : () => Navigator.pop(ctx),
                            child: Text(AppLocalizations.of(context)!.cancel,
                                style: const TextStyle(
                                    color: Colors.white54,
                                    fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: ElevatedButton.icon(
                              onPressed: (_isLoading || selectedPlanId == null)
                                  ? null
                                  : () async {
                                      Navigator.pop(ctx); // Close dialog first
                                      setState(() => _isLoading = true);
                                      try {
                                        final resultData = await StripeService
                                            .initiateStripePurchase(
                                          planId: selectedPlanId!,
                                          context: context,
                                          saveCard: saveCard,
                                          stripeCustomerId: hasSavedCard && saveCard
                                              ? existingCustomerId
                                              : null,
                                        );

                                        if (!context.mounted) return;

                                        if (resultData.result ==
                                            StripePaymentResult.success) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  AppLocalizations.of(context)!.paymentVerified),
                                              backgroundColor:
                                                  Color(0xFF10B981),
                                            ),
                                          );

                                          // Save new customer ID if returned and different
                                          if (resultData.stripeCustomerId != null && 
                                              resultData.stripeCustomerId != existingCustomerId) {
                                            final userId = Supabase.instance.client.auth.currentUser?.id;
                                            if (userId != null) {
                                              await Supabase.instance.client
                                                .from('profiles')
                                                .update({'stripe_customer_id': resultData.stripeCustomerId})
                                                .eq('id', userId);
                                              
                                              // Update local player state if possible
                                              if (context.mounted) {
                                                Provider.of<PlayerProvider>(context, listen: false).refreshProfile();
                                              }
                                            }
                                          }
                                          await Future.delayed(
                                              const Duration(seconds: 3));
                                          if (context.mounted) {
                                            await Provider.of<PlayerProvider>(
                                                    context,
                                                    listen: false)
                                                .refreshProfile();
                                            await _loadRecentTransactions();
                                          }
                                        } else if (resultData.result ==
                                            StripePaymentResult.cancelled) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                                content:
                                                    Text(AppLocalizations.of(context)!.operationCancelled)),
                                          );
                                        }
                                        // StripePaymentResult.failed already shows its own SnackBar inside StripeService
                                      } finally {
                                        if (mounted) {
                                          setState(() => _isLoading = false);
                                        }
                                        _loadRecentTransactions();
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF635BFF),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              icon: _isLoading
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2, color: Colors.white))
                                  : const Icon(Icons.lock_rounded, size: 16),
                              label: Text(
                                AppLocalizations.of(context)!.pay,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }


  void _showWithdrawDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => WithdrawalMethodSelector(
        onMethodSelected: (method) {
          Navigator.pop(ctx);
          // Allow bottom sheet animation to finish
          Future.delayed(const Duration(milliseconds: 300), () {
            if (mounted) _showWithdrawPlanDialog(method);
          });
        },
      ),
    );
  }

  void _showWithdrawPlanDialog(Map<String, dynamic> method) {
    String? selectedPlanId;
    final type = method['type'];
    final isStripe = type == 'stripe';
    final isPaypal = type == 'paypal';
    final isAutomatedStripe = method['is_automated'] == true;
    final bankCode = method['bank_code'] ?? '???';
    final phone = method['phone_number'] ?? '???';
    final email = method['identifier'] ?? '???';

    // Combined future: check rate validity AND load plans in parallel
    // Only check BCV rate for Pago Movil
    final configService =
        AppConfigService(supabaseClient: Supabase.instance.client);
    final combinedFuture = Future.wait([
      WithdrawalPlanService(supabaseClient: Supabase.instance.client)
          .fetchActivePlans(),
      (isStripe || isPaypal) ? Future.value(true) : configService.isBcvRateValid(),
    ]);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: const Color(0xFF1A1A1D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(
                  color: isStripe
                      ? const Color(0xFF635BFF)
                      : (isPaypal ? const Color(0xFF0070BA) : AppTheme.secondaryPink),
                  width: 1),
            ),
            title: Row(
              children: [
                Icon(
                    isStripe || isPaypal
                        ? Icons.account_balance_wallet_rounded
                        : Icons.publish_rounded,
                    color: isStripe
                        ? const Color(0xFF635BFF)
                        : (isPaypal ? const Color(0xFF0070BA) : AppTheme.secondaryPink),
                    size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.withdrawClovers,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: 'Orbitron'),
                      ),
                      Text(
                        isAutomatedStripe
                            ? AppLocalizations.of(context)!.wltToLinkedStripeAccount
                            : (isStripe
                                ? AppLocalizations.of(context)!.wltToStripe(email)
                                : (isPaypal ? AppLocalizations.of(context)!.wltToPaypal(email) : AppLocalizations.of(context)!.wltToBank(bankCode, phone))),
                        style: const TextStyle(
                            color: Colors.white60, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: FutureBuilder<List<dynamic>>(
                future: combinedFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return SizedBox(
                      height: 200,
                      child: LoadingIndicator(
                          color: isStripe
                              ? const Color(0xFF635BFF)
                              : AppTheme.secondaryPink),
                    );
                  }

                  if (snapshot.hasError) {
                    return SizedBox(
                      height: 100,
                      child: Center(
                        child: Text(
                          'Error: ${snapshot.error}',
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    );
                  }

                  final plans =
                      (snapshot.data?[0] as List<WithdrawalPlan>?) ?? [];
                  final isRateValid = (snapshot.data?[1] as bool?) ?? false;

                  if (plans.isEmpty) {
                    return SizedBox(
                      height: 100,
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context)!.noWithdrawalPlans,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ),
                    );
                  }

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── INFO: Automated Stripe Banner ──
                      if (isAutomatedStripe) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF635BFF).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: const Color(0xFF635BFF).withValues(alpha: 0.5)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.verified_user_rounded,
                                  color: Color(0xFF635BFF), size: 22),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  AppLocalizations.of(context)!.automatedStripeNote,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      // ── FAIL-SAFE: Maintenance Banner ──
                      if (!isRateValid) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.redAccent.withValues(alpha: 0.5)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.warning_amber_rounded,
                                  color: Colors.redAccent, size: 22),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  AppLocalizations.of(context)!.exchangeMaintenanceTitle,
                                  style: const TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Text(
                        AppLocalizations.of(context)!.selectWithdrawAmount,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 16),
                      // Plan Cards
                      ...plans.map((plan) {
                        final isSelected = selectedPlanId == plan.id;
                        return GestureDetector(
                          onTap: isRateValid
                              ? () => setState(() => selectedPlanId = plan.id)
                              : null, // Disable selection when rate is stale
                          child: Opacity(
                            opacity: isRateValid ? 1.0 : 0.5,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (isStripe
                                        ? const Color(0xFF635BFF)
                                            .withValues(alpha: 0.2)
                                        : AppTheme.secondaryPink
                                            .withValues(alpha: 0.2))
                                    : Colors.white.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? (isStripe
                                          ? const Color(0xFF635BFF)
                                          : AppTheme.secondaryPink)
                                      : Colors.white.withValues(alpha: 0.1),
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Icon
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: (isStripe
                                              ? const Color(0xFF635BFF)
                                              : AppTheme.secondaryPink)
                                          .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Text(
                                        isStripe ? '💳' : (plan.icon ?? '💸'),
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Info
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          plan.name,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '${AppLocalizations.of(context)!.cost}: ${plan.cloversCost} ',
                                              style: const TextStyle(
                                                color: Colors.white60,
                                                fontSize: 14,
                                              ),
                                            ),
                                            const CoinImage(size: 14),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Amount
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        plan.formattedAmountUsd,
                                        style: TextStyle(
                                          color: isSelected
                                              ? (isStripe
                                                  ? const Color(0xFF635BFF)
                                                  : AppTheme.secondaryPink)
                                              : Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                      const Text(
                                        'USD',
                                        style: TextStyle(
                                            color: Colors.white54,
                                            fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  // Check
                                  if (isSelected) ...[
                                    const SizedBox(width: 8),
                                    const Icon(Icons.check_circle,
                                        color: AppTheme.secondaryPink),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      if (_isLoading)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: LoadingIndicator(
                              color: isStripe
                                  ? const Color(0xFF635BFF)
                                  : AppTheme.secondaryPink,
                              fontSize: 14),
                        ),
                    ],
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: _isLoading ? null : () => Navigator.pop(ctx),
                child: Text(
                  AppLocalizations.of(context)!.cancel,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              FutureBuilder<List<dynamic>>(
                future: combinedFuture,
                builder: (context, snapshot) {
                  final isRateValid = (snapshot.data?[1] as bool?) ?? false;
                  return ElevatedButton(
                    onPressed:
                        (_isLoading || selectedPlanId == null || !isRateValid)
                            ? null
                            : () async {
                                setState(() => _isLoading = true);
                                await _processWithdrawalWithPlan(
                                    selectedPlanId!, method);
                                if (mounted) setState(() => _isLoading = false);
                                if (ctx.mounted) Navigator.pop(ctx);
                              },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isStripe
                          ? const Color(0xFF635BFF)
                          : AppTheme.secondaryPink,
                      disabledBackgroundColor: Colors.grey.withValues(alpha: 0.3),
                    ),
                    child: Text(
                      isRateValid ? AppLocalizations.of(context)!.confirmWithdrawal : AppLocalizations.of(context)!.inMaintenance,
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  /// Process withdrawal using a withdrawal plan ID.
  ///
  /// Sends plan_id to api_withdraw_funds Edge Function which handles:
  /// - Fetching plan details from withdrawal_plans table
  /// - Converting USD to VES using exchange rate from app_config
  /// - Validating clover balance
  /// - Processing the payment
  Future<void> _processWithdrawalWithPlan(
      String planId, Map<String, dynamic> method) async {
    try {
      debugPrint('[WalletScreen] Processing withdrawal with plan: $planId');

      final response = await Supabase.instance.client.functions.invoke(
        'api_withdraw_funds',
        body: {
          'plan_id': planId,
          'payment_method_id': method['id'],
          // Legacy support or fallback (optional since we've updated it)
          'bank': method['bank_code'],
          'dni': method['dni'],
          'phone': method['phone_number'],
        },
      );

      if (!mounted) return;

      if (response.status != 200) {
        final errorData = response.data;
        throw Exception(
            errorData?['error'] ?? 'Error en el servidor (${response.status})');
      }

      final data = response.data;
      if (data?['success'] == true) {
        final isPending = data?['pending'] == true;
        final message = data?['message'] ?? (isPending
              ? AppLocalizations.of(context)!.withdrawalInProcess
              : AppLocalizations.of(context)!.withdrawalSuccess);
              
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(message),
          backgroundColor:
              isPending ? AppTheme.accentGold : AppTheme.successGreen,
        ));
        // Refresh balance and history
        await Provider.of<PlayerProvider>(context, listen: false)
            .refreshProfile();
        _loadRecentTransactions();
      } else {
        throw Exception(data?['error'] ?? AppLocalizations.of(context)!.wltUnknownError);
      }
    } catch (e) {
      debugPrint('[WalletScreen] Withdrawal error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppTheme.dangerRed,
        ));
      }
    }
  }

  Widget _buildBottomNavBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.weekend, AppLocalizations.of(context)!.local),
            _buildNavItem(1, Icons.explore, AppLocalizations.of(context)!.scenarios),
            _buildNavItem(2, Icons.account_balance_wallet, AppLocalizations.of(context)!.recharge),
            _buildNavItem(3, Icons.person, AppLocalizations.of(context)!.profile),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = index == 2; // Recargas is always selected in this screen
    return GestureDetector(
      onTap: () {
        // Navigation logic
        switch (index) {
          case 0: // Local
            _showComingSoonDialog(label);
            break;
          case 1: // Escenarios
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ScenariosScreen(),
              ),
            );
            break;
          case 2: // Recargas - already here
            break;
          case 3: // Perfil
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );
            break;
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.accentGold : Colors.white54,
              size: isSelected ? 24 : 22,
            ),
            if (isSelected) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.accentGold,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showComingSoonDialog(String featureName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppTheme.accentGold.withValues(alpha: 0.3)),
        ),
        title: Row(
          children: [
            const Icon(Icons.construction, color: AppTheme.accentGold),
            const SizedBox(width: 12),
            Text(
              AppLocalizations.of(context)!.comingSoon,
              style:
                  const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          AppLocalizations.of(context)!.featureComingSoon(featureName),
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              AppLocalizations.of(context)!.understood,
              style: TextStyle(color: AppTheme.accentGold),
            ),
          ),
        ],
      ),
    );
  }

}

class _CyberRingButton extends StatelessWidget {
  final double size;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color color;

  const _CyberRingButton({
    required this.size,
    required this.icon,
    this.onPressed,
    this.color = const Color(0xFFFECB00),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1.0,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.4),
            border: Border.all(
              color: color.withValues(alpha: 0.6),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.1),
                blurRadius: 8,
              ),
            ],
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: size * 0.5,
          ),
        ),
      ),
    );
  }
}
