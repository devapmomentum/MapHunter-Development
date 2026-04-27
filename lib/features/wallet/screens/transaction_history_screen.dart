import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/stripe_service.dart';
import '../../auth/providers/player_provider.dart';
import '../../../shared/widgets/animated_cyber_background.dart';
import '../../../shared/widgets/glitch_text.dart';
import '../../../shared/widgets/loading_overlay.dart';
import '../models/transaction_item.dart';
import '../repositories/transaction_repository.dart';
import '../providers/wallet_provider.dart'; // Keep for balance refresh only
import '../widgets/payment_webview_modal.dart';
import '../widgets/payment_validation_widget.dart';
import '../widgets/transaction_card.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../l10n/app_localizations.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final ITransactionRepository _repository = SupabaseTransactionRepository();
  late Future<List<TransactionItem>> _transactionsFuture;

  String _selectedFilter =
      'All'; // 'All', 'Successful', 'Pending', 'Cancelled', 'Expired'
  final List<String> _filters = [
    'All',
    'Successful',
    'Pending',
    'Cancelled',
    'Expired'
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _transactionsFuture = _repository.getMyTransactions();
    });
    // Also refresh balance in background
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WalletProvider>(context, listen: false).refreshBalance();
    });
  }

  void _onResumePayment(String url) async {
    final bool? result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.1),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          child: PaymentWebViewModal(paymentUrl: url),
        ),
      ),
    );

    if (result == true) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.paymentCompleted),
          backgroundColor: AppTheme.successGreen,
        ),
      );
      _loadData();
    }
  }

  Future<void> _onResumeStripePayment(TransactionItem item) async {
    if (!StripeService.isAvailable) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.stripeNotAvailable),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    try {
      LoadingOverlay.show(context, message: AppLocalizations.of(context)!.resumingPayment);

      final response = await Supabase.instance.client.functions.invoke(
        'stripe-resume-payment',
        body: {'order_id': item.id},
      );

      if (mounted) LoadingOverlay.hide(context);

      if (response.status != 200) {
        final errorMsg = (response.data as Map<String, dynamic>?)?['error'] ?? AppLocalizations.of(context)!.unknownError;
        throw Exception(errorMsg);
      }

      final data = response.data as Map<String, dynamic>;
      if (data['success'] != true) {
        throw Exception(data['error'] ?? AppLocalizations.of(context)!.invalidServerResponse);
      }

      final paymentData = data['data'] as Map<String, dynamic>;
      final clientSecret = paymentData['client_secret'] as String?;
      final checkoutUrl = paymentData['checkout_url'] as String?;
      final isCheckoutSession = paymentData['is_checkout_session'] == true;
      final stripeCustomerId = paymentData['stripe_customer_id'] as String?;
      final ephemeralKeySecret = paymentData['ephemeral_key_secret'] as String?;

      // If it's a Checkout Session (web order), open the checkout URL
      if (isCheckoutSession && checkoutUrl != null && checkoutUrl.isNotEmpty) {
        final uri = Uri.parse(checkoutUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          // Refresh after user returns
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) _loadData();
          });
          return;
        } else {
          throw Exception(AppLocalizations.of(context)!.couldNotOpenPaymentUrl);
        }
      }

      // For mobile PaymentIntent orders, we need a client_secret
      if (clientSecret == null || clientSecret.isEmpty) {
        throw Exception(AppLocalizations.of(context)!.couldNotRecoverPaymentData);
      }

      if (kIsWeb) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.completePaymentWebWarning),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // Initialize and present the Payment Sheet
      final sheetParams = (stripeCustomerId != null && ephemeralKeySecret != null)
          ? SetupPaymentSheetParameters(
              paymentIntentClientSecret: clientSecret,
              merchantDisplayName: 'MapHunter',
              customerId: stripeCustomerId,
              customerEphemeralKeySecret: ephemeralKeySecret,
              style: ThemeMode.dark,
              appearance: const PaymentSheetAppearance(
                colors: PaymentSheetAppearanceColors(
                  primary: Color(0xFFFECB00),
                  background: Color(0xFF151517),
                  componentBackground: Color(0xFF1E1E21),
                  primaryText: Colors.white,
                  secondaryText: Color(0xFFAAAAAA),
                ),
                shapes: PaymentSheetShape(
                  borderWidth: 1.5,
                  borderRadius: 12.0,
                ),
              ),
            )
          : SetupPaymentSheetParameters(
              paymentIntentClientSecret: clientSecret,
              merchantDisplayName: 'MapHunter',
              style: ThemeMode.dark,
              appearance: const PaymentSheetAppearance(
                colors: PaymentSheetAppearanceColors(
                  primary: Color(0xFFFECB00),
                  background: Color(0xFF151517),
                  componentBackground: Color(0xFF1E1E21),
                  primaryText: Colors.white,
                  secondaryText: Color(0xFFAAAAAA),
                ),
                shapes: PaymentSheetShape(
                  borderWidth: 1.5,
                  borderRadius: 12.0,
                ),
              ),
            );

      await Stripe.instance.initPaymentSheet(paymentSheetParameters: sheetParams);
      await Stripe.instance.presentPaymentSheet();

      // If we get here, payment succeeded
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.paymentCompletedSuccess),
            backgroundColor: AppTheme.successGreen,
          ),
        );
        _loadData();
      }
    } on StripeException catch (e) {
      if (e.error.code == FailureCode.Canceled) {
        debugPrint('[StripeResume] User cancelled payment sheet');
      } else {
        debugPrint('[StripeResume] Stripe error: ${e.error.message}');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.unexpectedError(e.error.localizedMessage ?? e.error.message ?? "Error")),
              backgroundColor: AppTheme.dangerRed,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) LoadingOverlay.hide(context);
      debugPrint('[StripeResume] Error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$e'),
            backgroundColor: AppTheme.dangerRed,
          ),
        );
      }
    }
  }

  void _onValidateMpay(TransactionItem item) async {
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
      Provider.of<WalletProvider>(context, listen: false).refreshBalance();
      _loadData();
    } else {
      _loadData();
    }
  }

  List<TransactionItem> _filterTransactions(List<TransactionItem> allItems) {
    if (_selectedFilter == 'All') {
      return allItems;
    }

    return allItems.where((tx) {
      final status = tx.status.toLowerCase();

      switch (_selectedFilter) {
        case 'Successful':
          return status == 'completed' ||
              status == 'success' ||
              status == 'paid';
        case 'Pending':
          return status == 'pending';
        case 'Cancelled':
          return status == 'cancelled';
        case 'Expired':
          return status == 'expired';
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final playerProvider = Provider.of<PlayerProvider>(context);
    // Logic for background image (dynamic)
    final isDayNightMode = playerProvider.isDarkMode;
    // Logic for UI components (Always Dark)
    const bool isDarkUI = true;

    return Scaffold(
      backgroundColor: const Color(0xFF151517), // Always dark
      body: Stack(
        children: [
          // Theme-dependent Background Image (Remains dynamic)
          Positioned.fill(
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                isDayNightMode
                    ? 'assets/images/fotogrupalnoche.png'
                    : 'assets/images/personajesgrupal.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: isDarkUI ? const Color(0xFF151517) : Colors.white,
                ),
              ),
            ),
          ),
          AnimatedCyberBackground(
            showBackgroundBase: false,
            showParticles: false,
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        _CyberRingButton(
                          size: 40,
                          icon: Icons.arrow_back_ios_new_rounded,
                          onPressed: () => Navigator.pop(context),
                          color: AppTheme.accentGold,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          AppLocalizations.of(context)!.historyTitle,
                          style: const TextStyle(
                            color: AppTheme.accentGold,
                            fontFamily: 'Orbitron',
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.refresh,
                              color: AppTheme.accentGold),
                          onPressed: _loadData,
                        ),
                      ],
                    ),
                  ),

                  // Filters - REFACTORED TO AVOID SCROLLING (Fixed Row with Expanded children)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 15),
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      children: _filters.map((filter) {
                        final isSelected = _selectedFilter == filter;

                        IconData icon;
                        Color iconColor;
                        String shortLabel;
                        final l10n = AppLocalizations.of(context)!;

                        switch (filter) {
                          case 'Successful':
                            icon = Icons.check_circle_outline;
                            iconColor = AppTheme.successGreen;
                            shortLabel = l10n.filterSuccessful;
                            break;
                          case 'Pending':
                            icon = Icons.access_time_rounded;
                            iconColor = Colors.orangeAccent;
                            shortLabel = l10n.filterPending;
                            break;
                          case 'Cancelled':
                            icon = Icons.error_outline_rounded;
                            iconColor = AppTheme.dangerRed;
                            shortLabel = l10n.filterCancelled;
                            break;
                          case 'Expired':
                            icon = Icons.timer_off_outlined;
                            iconColor = Colors.grey;
                            shortLabel = l10n.expiresShort;
                            break;
                          default:
                            icon = Icons.all_inclusive_rounded;
                            iconColor = AppTheme.accentGold;
                            shortLabel = l10n.all;
                        }

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: InkWell(
                              onTap: () =>
                                  setState(() => _selectedFilter = filter),
                              borderRadius: BorderRadius.circular(10),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppTheme.accentGold.withOpacity(0.2)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppTheme.accentGold.withOpacity(0.5)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(icon,
                                        size: 14,
                                        color: isSelected
                                            ? AppTheme.accentGold
                                            : iconColor.withOpacity(0.8)),
                                    const SizedBox(height: 4),
                                    Text(
                                      shortLabel,
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.white60,
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Transaction List FutureBuilder
                  Expanded(
                    child: FutureBuilder<List<TransactionItem>>(
                      future: _transactionsFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator(
                                  color: AppTheme.accentGold));
                        }

                        if (snapshot.hasError) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.error_outline,
                                      size: 48, color: AppTheme.dangerRed),
                                  const SizedBox(height: 16),
                                  Text(
                                    AppLocalizations.of(context)!.errorLoadingHistory(snapshot.error.toString()),
                                    textAlign: TextAlign.center,
                                    style:
                                        const TextStyle(color: Colors.white70),
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: _loadData,
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppTheme.primaryPurple),
                                    child: Text(AppLocalizations.of(context)!.retry),
                                  )
                                ],
                              ),
                            ),
                          );
                        }

                        final allItems = snapshot.data ?? [];
                        final filteredItems = _filterTransactions(allItems);

                        if (filteredItems.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.history_toggle_off,
                                    size: 60, color: Colors.white24),
                                const SizedBox(height: 16),
                                Text(
                                  allItems.isEmpty
                                      ? AppLocalizations.of(context)!.noMovementsYet
                                      : AppLocalizations.of(context)!.noTransactionsFilter,
                                  style: const TextStyle(color: Colors.white54),
                                ),
                              ],
                            ),
                          );
                        }

                        return ListView.builder(
                          padding: const EdgeInsets.only(bottom: 20),
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            return TransactionCard(
                              item: item,
                              onResumePayment: item.canResumePayment
                                  ? () {
                                      if (item.gateway == 'stripe' && item.stripePaymentIntentId != null) {
                                        _onResumeStripePayment(item);
                                      } else if (item.paymentUrl != null && item.paymentUrl!.isNotEmpty) {
                                        _onResumePayment(item.paymentUrl!);
                                      }
                                    }
                                  : null,
                              onCancelOrder: item.canCancel
                                  ? () async {
                                      // Confirmation Dialog
                                      final confirm = await showDialog<bool>(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          backgroundColor: AppTheme.cardBg,
                                          title: Text(AppLocalizations.of(context)!.cancelOrderTitle,
                                              style: const TextStyle(
                                                  color: Colors.white)),
                                          content: Text(
                                            AppLocalizations.of(context)!.cancelOrderConfirm,
                                            style: const TextStyle(
                                                color: Colors.white70),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, false),
                                              child: Text(AppLocalizations.of(context)!.no,
                                                  style: const TextStyle(
                                                      color: Colors.white54)),
                                            ),
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, true),
                                              child: Text(AppLocalizations.of(context)!.yesCancelLabel,
                                                  style: const TextStyle(
                                                      color:
                                                          AppTheme.dangerRed)),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (confirm != true) return;

                                      try {
                                        bool success;
                                        if (item.canCancelWithdrawal) {
                                          LoadingOverlay.show(context, message: AppLocalizations.of(context)!.cancellingWithdrawal);
                                          success = await _repository.cancelWithdrawal(item.id);
                                        } else {
                                          LoadingOverlay.show(context, message: AppLocalizations.of(context)!.cancellingOrder);
                                          success = await _repository.cancelOrder(item.id);
                                        }

                                        if (mounted) LoadingOverlay.hide(context);
                                        if (mounted) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(success 
                                                ? (item.canCancelWithdrawal ? AppLocalizations.of(context)!.withdrawalCancelled : AppLocalizations.of(context)!.orderCancelled)
                                                : AppLocalizations.of(context)!.cancelError),
                                              backgroundColor: success ? AppTheme.successGreen : AppTheme.dangerRed,
                                            ),
                                          );
                                          // Refresh balance in background if withdrawal cancelled
                                          if (success && item.canCancelWithdrawal) {
                                            Provider.of<WalletProvider>(context, listen: false).refreshBalance();
                                          }
                                        }
                                      } catch (e) {
                                        if (mounted) LoadingOverlay.hide(context);
                                        debugPrint('Error in cancellation: $e');
                                      } finally {
                                        _loadData();
                                      }
                                    }
                                  : null,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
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
            color: color.withOpacity(0.3),
            width: 1.0,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withOpacity(0.4),
            border: Border.all(
              color: color.withOpacity(0.6),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.1),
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
