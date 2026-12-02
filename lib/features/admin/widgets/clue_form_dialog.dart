import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/theme/app_theme.dart';
import '../../game/models/clue.dart';
import '../../game/providers/event_provider.dart';
import '../../../l10n/app_localizations.dart';

class ClueFormDialog extends StatefulWidget {
  final Clue? clue; // Si es null, es modo creación
  final String eventId;
  final double? eventLatitude;
  final double? eventLongitude;

  const ClueFormDialog({
    super.key,
    this.clue,
    required this.eventId,
    this.eventLatitude,
    this.eventLongitude,
  });

  @override
  State<ClueFormDialog> createState() => _ClueFormDialogState();
}

class _ClueFormDialogState extends State<ClueFormDialog> {
  late TextEditingController _titleController;
  late TextEditingController _questionController;
  late TextEditingController _answerController;
  late TextEditingController _xpController;

  late TextEditingController _hintController;
  late TextEditingController _latController;
  late TextEditingController _longController;

  PuzzleType _selectedType = PuzzleType.slidingPuzzle;
  double? _latitude;
  double? _longitude;

  @override
  void initState() {
    super.initState();
    final c = widget.clue;
    _titleController = TextEditingController(text: c?.title ?? '');
    _questionController = TextEditingController(text: c?.riddleQuestion ?? '');
    _answerController = TextEditingController(text: c?.riddleAnswer ?? '');
    _xpController = TextEditingController(text: c?.xpReward.toString() ?? '50');

    _hintController = TextEditingController(text: c?.hint ?? '');
    _latController = TextEditingController(text: c?.latitude?.toString() ?? '');
    _longController = TextEditingController(text: c?.longitude?.toString() ?? '');

    if (c != null) {
      _selectedType = c.puzzleType;
      _latitude = c.latitude;
      _longitude = c.longitude;
    } else {
      // Valor por defecto para pregunta al crear
      _questionController.text = _selectedType.defaultQuestion;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _questionController.dispose();
    _answerController.dispose();
    _xpController.dispose();

    _hintController.dispose();
    _latController.dispose();
    _longController.dispose();
    super.dispose();
  }

  InputDecoration _buildInputDecoration(BuildContext context, String label, {IconData? icon}) {
    return AppTheme.inputDecoration(
      context: context,
      label: label,
      icon: icon,
    ).copyWith(
      fillColor: Theme.of(context).dividerColor.withValues(alpha: 0.03),
    );
  }

  Future<void> _handleDelete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardTheme.color,
        surfaceTintColor: Colors.transparent,
        title: Text(AppLocalizations.of(context)!.deleteClueTitle, 
          style: TextStyle(color: Theme.of(context).textTheme.displayLarge?.color, fontWeight: FontWeight.bold)),
        content: Text(
            AppLocalizations.of(context)!.deleteClueConfirm,
            style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(context)!.cancel, style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(context)!.delete.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      try {
        await Provider.of<EventProvider>(context, listen: false)
            .deleteClue(widget.clue!.id);
        if (mounted) {
          Navigator.pop(context, true); // Retorna true para indicar cambio
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(AppLocalizations.of(context)!.clueDeleted)));
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      }
    }
  }

  Future<void> _handleSave() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.titleRequired)));
      return;
    }

    try {
      final isEdit = widget.clue != null;
      Clue newClue;
      
      if (isEdit || _selectedType != PuzzleType.slidingPuzzle) { 
          // When editing, always use type-aware path to preserve the clue's original type.
          // When creating, enter here if a non-default puzzle type was selected.
          
          final type = isEdit ? widget.clue!.type : ClueType.minigame;
          
          if (type == ClueType.minigame) {
             newClue = OnlineClue(
              id: isEdit ? widget.clue!.id : '',
              title: _titleController.text,
              hint: _hintController.text,
              type: type,
              xpReward: int.tryParse(_xpController.text) ?? 50,
              // coinReward: int.tryParse(_coinController.text) ?? 10, // REMOVED
              puzzleType: _selectedType,
              riddleQuestion: _questionController.text,
              riddleAnswer: _answerController.text,
              minigameUrl: isEdit && widget.clue is OnlineClue ? (widget.clue as OnlineClue).minigameUrl : null,
              isLocked: isEdit ? widget.clue!.isLocked : true,
              isCompleted: isEdit ? widget.clue!.isCompleted : false,
              sequenceIndex: isEdit ? widget.clue!.sequenceIndex : 0,
              latitude: _latitude,
              longitude: _longitude,
            );
          } else {
             newClue = PhysicalClue(
              id: isEdit ? widget.clue!.id : '',
              title: _titleController.text,
              hint: _hintController.text,
              type: type,
              xpReward: int.tryParse(_xpController.text) ?? 50,
              // coinReward: int.tryParse(_coinController.text) ?? 10, // REMOVED
              latitude: _latitude,
              longitude: _longitude,
              qrCode: isEdit && widget.clue is PhysicalClue ? (widget.clue as PhysicalClue).qrCode : null,
              isLocked: isEdit ? widget.clue!.isLocked : true,
              isCompleted: isEdit ? widget.clue!.isCompleted : false,
              sequenceIndex: isEdit ? widget.clue!.sequenceIndex : 0,
            );
          }
      } else {
         // Fallback default
         newClue = OnlineClue(
              id: isEdit ? widget.clue!.id : '',
              title: _titleController.text,
              hint: _hintController.text,
              type: ClueType.minigame,
              xpReward: int.tryParse(_xpController.text) ?? 50,
              // coinReward: int.tryParse(_coinController.text) ?? 10, // REMOVED
              puzzleType: _selectedType,
              riddleQuestion: _questionController.text,
              riddleAnswer: _answerController.text,
              isLocked: true,
              isCompleted: false,
              latitude: _latitude,
              longitude: _longitude,
         );
      }

      final provider = Provider.of<EventProvider>(context, listen: false);
      if (isEdit) {
        await provider.updateClue(newClue);
      } else {
        await provider.addClue(widget.eventId, newClue);
      }

      if (mounted) {
        Navigator.pop(context, true); // Retorna true para indicar éxito
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(isEdit ? AppLocalizations.of(context)!.clueUpdated : AppLocalizations.of(context)!.clueAdded)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _useCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) throw Exception("GPS desactivado");

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception("Permiso denegado");
        }
      }

      Position position = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.best));
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _latController.text = _latitude.toString();
        _longController.text = _longitude.toString();
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.errorGeneral(e.toString()))));
      }
    }
  }

  void _useEventLocation() {
    if (widget.eventLatitude != null && widget.eventLongitude != null) {
      setState(() {
        _latitude = widget.eventLatitude;
        _longitude = widget.eventLongitude;
        _latController.text = _latitude.toString();
        _longController.text = _longitude.toString();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.eventLocationNotDefined)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.clue != null;

    return AlertDialog(
      backgroundColor: Theme.of(context).cardTheme.color,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Text(isEdit ? AppLocalizations.of(context)!.editClue : AppLocalizations.of(context)!.newClue,
          style: TextStyle(
              color: Theme.of(context).textTheme.displayLarge?.color, 
              fontWeight: FontWeight.w900,
              fontSize: 20)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.configTitle,
                style: TextStyle(
                    color: AppTheme.lGoldAction,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                    letterSpacing: 1)),
            const SizedBox(height: 12),
            DropdownButtonFormField<PuzzleType>(
              initialValue: _selectedType,
              dropdownColor: Theme.of(context).cardTheme.color,
              isExpanded: true,
              decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.minigameType, icon: Icons.games_rounded),
              style: TextStyle(color: Theme.of(context).textTheme.displayLarge?.color, fontWeight: FontWeight.w600),
              items: PuzzleType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type.label),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedType = val;
                    _questionController.text = val.defaultQuestion;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.clueTitle, icon: Icons.title_rounded),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _questionController,
              maxLines: 2,
              decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.playerInstruction, icon: Icons.help_outline_rounded),
            ),
            const SizedBox(height: 12),
            if (!_selectedType.isAutoValidation)
              TextFormField(
                controller: _answerController,
                decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.secretAnswer, icon: Icons.vpn_key_rounded),
              ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _xpController,
              keyboardType: TextInputType.number,
              decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.xpReward, icon: Icons.bolt_rounded),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                const Icon(Icons.location_on_rounded, color: AppTheme.lGoldAction, size: 18),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.locationOptional,
                    style: TextStyle(
                        color: Theme.of(context).textTheme.displayLarge?.color,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        letterSpacing: 1)),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _hintController,
              decoration: _buildInputDecoration(context, AppLocalizations.of(context)!.visualReference, icon: Icons.visibility_outlined),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _latController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: _buildInputDecoration(context, 'Latitud'),
                    onChanged: (v) => _latitude = double.tryParse(v),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _longController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: _buildInputDecoration(context, 'Longitud'),
                    onChanged: (v) => _longitude = double.tryParse(v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.store_rounded, size: 16),
                    label: Text(AppLocalizations.of(context)!.eventLocation, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.lGoldAction,
                      side: const BorderSide(color: AppTheme.lGoldAction),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _useEventLocation,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.my_location_rounded, size: 16),
                    label: Text(AppLocalizations.of(context)!.myGps, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.lGoldAction,
                      side: const BorderSide(color: AppTheme.lGoldAction),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _useCurrentLocation,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        if (isEdit)
          TextButton(
            onPressed: _handleDelete,
            child: Text(AppLocalizations.of(context)!.delete.toUpperCase(),
                style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context)!.cancel.toUpperCase(), 
            style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5))),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.lGoldAction,
              foregroundColor: Colors.white,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
          onPressed: _handleSave,
          child: Text(isEdit ? AppLocalizations.of(context)!.saveChanges : AppLocalizations.of(context)!.createClue,
              style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
      ],
    );
  }
}
