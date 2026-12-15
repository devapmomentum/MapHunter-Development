import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:map_hunter/l10n/app_localizations.dart';

/// A two-step confirmation dialog that prevents accidental resets.
/// The admin must type "REINICIAR" to unlock the confirm button.
class SafeResetConfirmDialog extends StatefulWidget {
  final String eventTitle;

  const SafeResetConfirmDialog({super.key, required this.eventTitle});

  @override
  State<SafeResetConfirmDialog> createState() => _SafeResetConfirmDialogState();
}

class _SafeResetConfirmDialogState extends State<SafeResetConfirmDialog> {
  final _controller = TextEditingController();
  bool _canConfirm = false;
  late String _confirmWord;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _confirmWord = AppLocalizations.of(context)!.safeResetConfirmWord;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      backgroundColor: Theme.of(context).cardTheme.color,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
          const SizedBox(width: 8),
          Expanded(
            child: Text(l10n.safeResetTitle,
                style: TextStyle(
                    color: Theme.of(context).textTheme.displayLarge?.color,
                    fontSize: 18,
                    fontWeight: FontWeight.w900)),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Evento: "${widget.eventTitle}"',
              style: const TextStyle(
                  color: AppTheme.lGoldAction, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),

            // What WILL be deleted
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.safeResetWillBeDeleted,
                      style: TextStyle(
                          color: Colors.red.shade700,
                          fontWeight: FontWeight.w900,
                          fontSize: 13)),
                  const SizedBox(height: 6),
                  _buildListItem(l10n.safeResetPlayerRegistrations, isRed: true),
                  _buildListItem(l10n.safeResetClueProgressAll, isRed: true),
                  _buildListItem(l10n.safeResetPowersTxCombat, isRed: true),
                  _buildListItem(l10n.safeResetBetsAwards, isRed: true),
                  _buildListItem(l10n.safeResetJoinRequests, isRed: true),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // What will NOT be deleted
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.withValues(alpha: 0.1)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.safeResetWillBePreserved,
                      style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w900,
                          fontSize: 13)),
                  const SizedBox(height: 6),
                  _buildListItem(l10n.safeResetAllClues, isRed: false),
                  _buildListItem(l10n.safeResetEventConfig, isRed: false),
                  _buildListItem(l10n.safeResetMallStores, isRed: false),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Confirmation input
            Text(
              l10n.safeResetTypeToConfirm,
              style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.6), fontSize: 13),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              style: TextStyle(
                  color: Theme.of(context).textTheme.displayLarge?.color,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: _confirmWord,
                hintStyle: TextStyle(
                    color: Theme.of(context)
                        .textTheme
                        .displayLarge
                        ?.color
                        ?.withValues(alpha: 0.1)),
                filled: true,
                fillColor: Theme.of(context).dividerColor.withValues(alpha: 0.03),
                prefixIcon: const Icon(Icons.security_rounded,
                    color: AppTheme.lGoldAction),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: _canConfirm
                        ? Colors.green
                        : Theme.of(context).dividerColor.withValues(alpha: 0.1),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: _canConfirm
                        ? Colors.green
                        : Theme.of(context).dividerColor.withValues(alpha: 0.1),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: _canConfirm ? Colors.green : AppTheme.lGoldAction,
                    width: 2,
                  ),
                ),
              ),
              textCapitalization: TextCapitalization.characters,
              onChanged: (value) {
                setState(() {
                  _canConfirm = value.trim().toUpperCase() == _confirmWord;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel,
              style: TextStyle(
                  color: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.color
                      ?.withValues(alpha: 0.5))),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _canConfirm
                ? Colors.redAccent
                : Theme.of(context).dividerColor.withValues(alpha: 0.1),
            foregroundColor: _canConfirm
                ? Colors.white
                : Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.3),
            elevation: _canConfirm ? 4 : 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          onPressed: _canConfirm ? () => Navigator.pop(context, true) : null,
          child: Text(
            _canConfirm ? l10n.safeResetButton : l10n.safeResetTypePlaceholder,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildListItem(String text, {required bool isRed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(Icons.circle,
              size: 6,
              color: (isRed ? Colors.red : Colors.green).withValues(alpha: 0.5)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    color: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.color
                        ?.withValues(alpha: 0.7),
                    fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
