import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import '../../../core/services/terms_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/models/player.dart';
import '../../game/providers/connectivity_provider.dart';
import '../../game/screens/game_mode_selector_screen.dart';
import '../providers/player_provider.dart';
import '../providers/profile_registration_provider.dart';
import '../widgets/hubmy_login_button.dart';
import '../widgets/phone_input_field.dart';
import 'avatar_selection_screen.dart';
import 'login_screen.dart';

class HubmyProfileCompletionScreen extends StatefulWidget {
  const HubmyProfileCompletionScreen({super.key});

  @override
  State<HubmyProfileCompletionScreen> createState() =>
      _HubmyProfileCompletionScreenState();
}

class _HubmyProfileCompletionScreenState
    extends State<HubmyProfileCompletionScreen> {
  static const List<String> acceptedDocumentTypes = ['V', 'E'];
  static const int minDocumentDigits = 6;
  static const int maxDocumentDigits = 9;
  static const int minPhoneDigits = 7;
  static const double fieldHeight = 58;
  static const double cornerRadius = 12;

  final _formKey = GlobalKey<FormState>();
  final _documentNumberController = TextEditingController();
  final _phoneController = TextEditingController();
  late final TapGestureRecognizer _termsTapRecognizer;
  String _documentType = acceptedDocumentTypes.first;
  bool _acceptedTerms = false;
  bool _isSaving = false;
  late final bool _isDocumentMissing;
  late final bool _isPhoneMissing;

  @override
  void initState() {
    super.initState();
    _termsTapRecognizer = TapGestureRecognizer()..onTap = _openTerms;
    final player =
        Provider.of<PlayerProvider>(context, listen: false).currentPlayer;
    _isDocumentMissing = player?.cedula == null || player!.cedula!.isEmpty;
    _isPhoneMissing = player?.phone == null || player!.phone!.isEmpty;
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _loadExistingPhone(player?.phone));
  }

  void _loadExistingPhone(String? e164Phone) {
    if (!mounted) return;
    final phoneProvider =
        Provider.of<ProfileRegistrationProvider>(context, listen: false);
    phoneProvider.loadFromE164(e164Phone);
    _phoneController.text = phoneProvider.phoneNumber;
  }

  @override
  void dispose() {
    _documentNumberController.dispose();
    _phoneController.dispose();
    _termsTapRecognizer.dispose();
    super.dispose();
  }

  Future<void> _openTerms() async {
    final baseUrl =
        dotenv.env['SUPABASE_URL']?.replaceAll(RegExp(r'/$'), '') ?? '';
    final anonKey = dotenv.env['SUPABASE_ANON_KEY'] ?? '';
    try {
      await getTermsService().launchTerms(baseUrl, anonKey);
    } catch (e) {
      debugPrint('HubmyProfileCompletionScreen: terms not opened: $e');
    }
  }

  String? _validateDocumentNumber(String? value) {
    final l10n = AppLocalizations.of(context)!;
    final digits = value?.trim() ?? '';
    if (digits.isEmpty) return l10n.idHint;
    if (digits.length < minDocumentDigits ||
        digits.length > maxDocumentDigits) {
      return l10n.hubmyIdDigitsRange;
    }
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    final l10n = AppLocalizations.of(context)!;
    final digits = ProfileRegistrationProvider.sanitizeNumber(value ?? '');
    if (digits.isEmpty) return l10n.phoneRequired;
    if (digits.length < minPhoneDigits) {
      return l10n.phoneMinDigits(minPhoneDigits);
    }
    return context
        .read<ProfileRegistrationProvider>()
        .validatePhone(value, minDigits: minPhoneDigits);
  }

  Future<void> _saveProfile() async {
    if (_isSaving) return;
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    if (!_acceptedTerms) {
      _showMessage(l10n.acceptTermsWarning, AppTheme.warningOrange);
      return;
    }

    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
    final phoneProvider =
        Provider.of<ProfileRegistrationProvider>(context, listen: false);

    setState(() => _isSaving = true);
    try {
      await playerProvider.updateProfile(
        cedula: _isDocumentMissing
            ? '$_documentType${_documentNumberController.text.trim()}'
            : null,
        phone: _isPhoneMissing ? phoneProvider.formattedPhone : null,
      );
      await playerProvider.refreshProfile();
      if (!mounted) return;

      final player = playerProvider.currentPlayer;
      if (player == null || player.needsHubmyProfileCompletion) {
        setState(() => _isSaving = false);
        _showMessage(l10n.invalid, AppTheme.dangerRed);
        return;
      }
      _continueToGame(player);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      _showMessage(e.toString(), AppTheme.dangerRed);
    }
  }

  void _continueToGame(Player player) {
    context.read<ConnectivityProvider>().startMonitoring();
    final hasValidAvatar = player.avatarId != null &&
        AvatarSelectionScreen.validAvatarIds.contains(player.avatarId);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => hasValidAvatar
            ? const GameModeSelectorScreen()
            : const AvatarSelectionScreen(eventId: null),
      ),
    );
  }

  Future<void> _logout() async {
    if (_isSaving) return;
    await Provider.of<PlayerProvider>(context, listen: false).logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _showMessage(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _toggleTermsAcceptance() {
    if (_isSaving) return;
    setState(() => _acceptedTerms = !_acceptedTerms);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final playerProvider = context.watch<PlayerProvider>();
    final isDarkMode = playerProvider.isDarkMode;
    final palette = _ProfileCompletionPalette.forMode(isDarkMode: isDarkMode);

    return PopScope(
      canPop: false,
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: palette.accent,
            selectionColor: palette.accent.withValues(alpha: 0.25),
            selectionHandleColor: palette.accent,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: _AuthBackground(isDarkMode: isDarkMode)),
            Scaffold(
              backgroundColor: Colors.transparent,
              resizeToAvoidBottomInset: true,
              body: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SafeArea(
                  child: Column(
                    children: [
                      _buildTopBar(playerProvider, isDarkMode),
                      Expanded(
                        child: Center(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: _EntranceTransition(
                                child: Column(
                                  children: [
                                    _buildFormCard(l10n, palette),
                                    const SizedBox(height: 12),
                                    _buildLogoutButton(l10n),
                                  ],
                                ),
                              ),
                            ),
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
      ),
    );
  }

  Widget _buildTopBar(PlayerProvider playerProvider, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          icon: Icon(
            isDarkMode
                ? Icons.wb_sunny_outlined
                : Icons.nightlight_round_outlined,
            color: Colors.white,
            size: 26,
          ),
          onPressed: () => playerProvider.toggleDarkMode(!isDarkMode),
        ),
      ),
    );
  }

  Widget _buildFormCard(
      AppLocalizations l10n, _ProfileCompletionPalette palette) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
          decoration: BoxDecoration(
            color: palette.cardSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: palette.cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: palette.cardShadow,
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(l10n, palette),
                const SizedBox(height: 26),
                if (_isDocumentMissing) ...[
                  _SectionLabel(
                    icon: Icons.badge_outlined,
                    text: l10n.hubmyProfileDocumentSection,
                    palette: palette,
                  ),
                  const SizedBox(height: 10),
                  _buildDocumentFields(l10n, palette),
                  const SizedBox(height: 20),
                ],
                if (_isPhoneMissing) ...[
                  _SectionLabel(
                    icon: Icons.phone_iphone_outlined,
                    text: l10n.hubmyProfilePhoneSection,
                    palette: palette,
                  ),
                  const SizedBox(height: 10),
                  GamePhoneInputField(
                    controller: _phoneController,
                    showLabel: false,
                    validator: _validatePhoneNumber,
                    backgroundColor: palette.fieldFill,
                    borderColor: palette.fieldBorder,
                    focusedBorderColor: palette.accent,
                    textColor: palette.textPrimary,
                    hintColor: palette.textHint,
                    labelColor: palette.textSecondary,
                    iconColor: palette.accent,
                    selectorBgColor: palette.sheetSurface,
                  ),
                  const SizedBox(height: 20),
                ],
                _buildTermsAcceptance(l10n, palette),
                const SizedBox(height: 22),
                _buildContinueButton(l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
      AppLocalizations l10n, _ProfileCompletionPalette palette) {
    return Column(
      children: [
        _HubmyConnectedBadge(label: l10n.hubmyConnectedBadge, palette: palette),
        const SizedBox(height: 18),
        Text(
          l10n.completeData,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: palette.title,
            shadows: palette.titleGlow,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 2,
          width: 90,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.transparent, palette.accent, Colors.transparent],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l10n.hubmyProfileCompletionDescription,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: palette.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  InputDecoration _fieldDecoration({
    required _ProfileCompletionPalette palette,
    required String hint,
    required IconData icon,
  }) {
    OutlineInputBorder outline(Color color, double width) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(cornerRadius),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: palette.textHint, fontSize: 14),
      prefixIcon: Icon(icon, color: palette.accent),
      filled: true,
      fillColor: palette.fieldFill,
      errorStyle: const TextStyle(color: AppTheme.dangerRed),
      errorMaxLines: 2,
      enabledBorder: outline(palette.fieldBorder, 1.5),
      disabledBorder: outline(palette.fieldBorder.withValues(alpha: 0.5), 1.5),
      focusedBorder: outline(palette.accent, 2),
      errorBorder: outline(AppTheme.dangerRed, 1.5),
      focusedErrorBorder: outline(AppTheme.dangerRed, 2),
    );
  }

  Widget _buildDocumentFields(
      AppLocalizations l10n, _ProfileCompletionPalette palette) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DocumentTypeSelector(
          types: acceptedDocumentTypes,
          selectedType: _documentType,
          height: fieldHeight,
          cornerRadius: cornerRadius,
          palette: palette,
          onSelected:
              _isSaving ? null : (type) => setState(() => _documentType = type),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextFormField(
            controller: _documentNumberController,
            enabled: !_isSaving,
            style: TextStyle(
              color: palette.textPrimary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(maxDocumentDigits),
            ],
            decoration: _fieldDecoration(
              palette: palette,
              hint: '12345678',
              icon: Icons.numbers_rounded,
            ),
            validator: _validateDocumentNumber,
          ),
        ),
      ],
    );
  }

  Widget _buildTermsAcceptance(
      AppLocalizations l10n, _ProfileCompletionPalette palette) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _toggleTermsAcceptance,
        borderRadius: BorderRadius.circular(cornerRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.fromLTRB(4, 6, 12, 6),
          decoration: BoxDecoration(
            color: _acceptedTerms
                ? palette.accent.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(cornerRadius),
            border: Border.all(
              color: _acceptedTerms
                  ? palette.accent.withValues(alpha: 0.6)
                  : palette.fieldBorder,
            ),
          ),
          child: Row(
            children: [
              Checkbox(
                value: _acceptedTerms,
                onChanged: _isSaving ? null : (_) => _toggleTermsAcceptance(),
                activeColor: palette.accent,
                checkColor: palette.onAccent,
                side: BorderSide(color: palette.textSecondary, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: l10n.iAcceptThe),
                      TextSpan(
                        text: l10n.termsAndConditions,
                        style: TextStyle(
                          color: palette.link,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: palette.link,
                        ),
                        recognizer: _termsTapRecognizer,
                      ),
                    ],
                  ),
                  style: TextStyle(
                    color: palette.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton(AppLocalizations l10n) {
    return SizedBox(
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.dGoldLight, AppTheme.dGoldMain],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(cornerRadius),
          boxShadow: [
            BoxShadow(
              color: AppTheme.dGoldMain.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _isSaving ? null : _saveProfile,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            foregroundColor: Colors.black,
            disabledBackgroundColor: Colors.transparent,
            disabledForegroundColor: Colors.black45,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cornerRadius),
            ),
          ),
          child: _isSaving
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.black54),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.continueLabel,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(AppLocalizations l10n) {
    return TextButton.icon(
      onPressed: _isSaving ? null : _logout,
      icon: const Icon(Icons.logout_rounded, size: 18),
      label: Text(
        l10n.logout,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
      style: TextButton.styleFrom(
        foregroundColor: Colors.white.withValues(alpha: 0.85),
        disabledForegroundColor: Colors.white38,
      ),
    );
  }
}

class _ProfileCompletionPalette {
  const _ProfileCompletionPalette({
    required this.cardSurface,
    required this.cardBorder,
    required this.cardShadow,
    required this.sheetSurface,
    required this.fieldFill,
    required this.fieldBorder,
    required this.title,
    required this.titleGlow,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.accent,
    required this.onAccent,
    required this.link,
  });

  factory _ProfileCompletionPalette.forMode({required bool isDarkMode}) {
    return isDarkMode ? dark : light;
  }

  static final dark = _ProfileCompletionPalette(
    cardSurface: AppTheme.dSurface1.withValues(alpha: 0.86),
    cardBorder: AppTheme.dGoldMain.withValues(alpha: 0.35),
    cardShadow: Colors.black.withValues(alpha: 0.45),
    sheetSurface: AppTheme.dSurface1,
    fieldFill: const Color(0xFF2A2A2E),
    fieldBorder: AppTheme.dBorder,
    title: AppTheme.dGoldMain,
    titleGlow: [
      Shadow(color: AppTheme.dGoldMain.withValues(alpha: 0.6), blurRadius: 10),
    ],
    textPrimary: Colors.white,
    textSecondary: Colors.white70,
    textHint: Colors.white38,
    accent: AppTheme.dGoldMain,
    onAccent: Colors.black,
    link: AppTheme.dGoldMain,
  );

  static final light = _ProfileCompletionPalette(
    cardSurface: Colors.white.withValues(alpha: 0.93),
    cardBorder: AppTheme.lGoldAction.withValues(alpha: 0.55),
    cardShadow: Colors.black.withValues(alpha: 0.18),
    sheetSurface: Colors.white,
    fieldFill: AppTheme.lSurfaceAlt,
    fieldBorder: const Color(0xFFD1D1DB),
    title: AppTheme.lGoldText,
    titleGlow: const [],
    textPrimary: const Color(0xFF1A1A1D),
    textSecondary: const Color(0xFF4A4A5A),
    textHint: Colors.black38,
    accent: AppTheme.lGoldText,
    onAccent: Colors.white,
    link: AppTheme.lGoldText,
  );

  final Color cardSurface;
  final Color cardBorder;
  final Color cardShadow;
  final Color sheetSurface;
  final Color fieldFill;
  final Color fieldBorder;
  final Color title;
  final List<Shadow> titleGlow;
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;
  final Color accent;
  final Color onAccent;
  final Color link;
}

class _AuthBackground extends StatelessWidget {
  const _AuthBackground({required this.isDarkMode});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.dSurface0,
      child: isDarkMode
          ? Image.asset(
              'assets/images/hero.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.45),
              colorBlendMode: BlendMode.darken,
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/loginclaro.png', fit: BoxFit.cover),
                ColoredBox(color: Colors.black.withValues(alpha: 0.2)),
              ],
            ),
    );
  }
}

class _EntranceTransition extends StatelessWidget {
  const _EntranceTransition({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, progress, child) => Opacity(
        opacity: progress,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - progress)),
          child: child,
        ),
      ),
    );
  }
}

class _HubmyConnectedBadge extends StatelessWidget {
  const _HubmyConnectedBadge({required this.label, required this.palette});

  final String label;
  final _ProfileCompletionPalette palette;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [HubmyLoginButton.hubmyMagenta, HubmyLoginButton.hubmyCyan],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.2),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: HubmyLoginButton.hubmyBlack,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/hubmy_mark.png',
                height: 14,
                filterQuality: FilterQuality.medium,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.check_circle_rounded,
                size: 14,
                color: HubmyLoginButton.hubmyCyan,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.icon,
    required this.text,
    required this.palette,
  });

  final IconData icon;
  final String text;
  final _ProfileCompletionPalette palette;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: palette.accent),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text.toUpperCase(),
            style: TextStyle(
              color: palette.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

class _DocumentTypeSelector extends StatelessWidget {
  const _DocumentTypeSelector({
    required this.types,
    required this.selectedType,
    required this.height,
    required this.cornerRadius,
    required this.palette,
    required this.onSelected,
  });

  static const double optionWidth = 40;

  final List<String> types;
  final String selectedType;
  final double height;
  final double cornerRadius;
  final _ProfileCompletionPalette palette;
  final ValueChanged<String>? onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: palette.fieldFill,
        borderRadius: BorderRadius.circular(cornerRadius),
        border: Border.all(color: palette.fieldBorder, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: types.map(_buildOption).toList(),
      ),
    );
  }

  Widget _buildOption(String type) {
    final isSelected = type == selectedType;
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onSelected == null ? null : () => onSelected!(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: optionWidth,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? palette.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(cornerRadius - 4),
          ),
          child: Text(
            type,
            style: TextStyle(
              color: isSelected ? palette.onAccent : palette.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
