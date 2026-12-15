import 'dart:io';
import 'package:flutter/foundation.dart'; // For kIsWeb
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';
import '../../game/widgets/sponsor_banner.dart';
import '../models/sponsor.dart';
import '../services/sponsor_service.dart';

class SponsorDetailScreen extends StatefulWidget {
  final Sponsor? sponsor; // If null, creating new

  const SponsorDetailScreen({super.key, this.sponsor});

  @override
  State<SponsorDetailScreen> createState() => _SponsorDetailScreenState();
}

class _SponsorDetailScreenState extends State<SponsorDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _sponsorService = SponsorService();
  final _imagePicker = ImagePicker();

  late TextEditingController _nameController;
  String _selectedPlan = 'bronce';
  bool _isActive = true;

  // Selected Files
  // Selected Files
  XFile? _logoFile;
  Uint8List? _logoBytes;

  XFile? _bannerFile;
  Uint8List? _bannerBytes;

  XFile? _assetFile;
  Uint8List? _assetBytes;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.sponsor?.name ?? '');
    _selectedPlan = widget.sponsor?.planType ?? 'bronce';
    _isActive = widget.sponsor?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(String type) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();

        // --- Validation: Max 2MB ---
        final sizeInMb = bytes.lengthInBytes / (1024 * 1024);
        if (sizeInMb > 2) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    AppLocalizations.of(context)!.adminImageTooLarge,
                    style: const TextStyle(color: Colors.white)),
                backgroundColor: AppTheme.warningOrange,
              ),
            );
          }
          return;
        }

        setState(() {
          switch (type) {
            case 'logo':
              _logoFile = pickedFile;
              _logoBytes = bytes;
              break;
            case 'banner':
              _bannerFile = pickedFile;
              _bannerBytes = bytes;
              break;
            case 'asset':
              _assetFile = pickedFile;
              _assetBytes = bytes;
              break;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.adminImageSelectError(e.toString()))),
        );
      }
    }
  }

  Future<void> _saveSponsor() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      if (widget.sponsor == null) {
        // CREATE
        await _sponsorService.createSponsor(
          name: _nameController.text.trim(),
          planType: _selectedPlan,
          isActive: _isActive,
          // Mobile Fallback
          logoFile:
              (!kIsWeb && _logoFile != null) ? File(_logoFile!.path) : null,
          bannerFile:
              (!kIsWeb && _bannerFile != null) ? File(_bannerFile!.path) : null,
          assetFile:
              (!kIsWeb && _assetFile != null) ? File(_assetFile!.path) : null,
          // Web Support
          logoBytes: kIsWeb ? _logoBytes : null,
          bannerBytes: kIsWeb ? _bannerBytes : null,
          assetBytes: kIsWeb ? _assetBytes : null,
          logoExtension: _logoFile?.name.split('.').last,
          bannerExtension: _bannerFile?.name.split('.').last,
          assetExtension: _assetFile?.name.split('.').last,
        );
      } else {
        // UPDATE
        await _sponsorService.updateSponsor(
          id: widget.sponsor!.id,
          name: _nameController.text.trim(),
          planType: _selectedPlan,
          isActive: _isActive,

          // Mobile Fallback
          logoFile:
              (!kIsWeb && _logoFile != null) ? File(_logoFile!.path) : null,
          bannerFile:
              (!kIsWeb && _bannerFile != null) ? File(_bannerFile!.path) : null,
          assetFile:
              (!kIsWeb && _assetFile != null) ? File(_assetFile!.path) : null,
          // Web Support
          logoBytes: kIsWeb ? _logoBytes : null,
          bannerBytes: kIsWeb ? _bannerBytes : null,
          assetBytes: kIsWeb ? _assetBytes : null,
          logoExtension: _logoFile?.name.split('.').last,
          bannerExtension: _bannerFile?.name.split('.').last,
          assetExtension: _assetFile?.name.split('.').last,

          currentLogoUrl: widget.sponsor!.logoUrl,
          currentBannerUrl: widget.sponsor!.bannerUrl,
          currentAssetUrl: widget.sponsor!.minigameAssetUrl,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.sponsorSavedSuccessfully)),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.adminSaveSponsorError(e.toString()))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: Theme.of(context).dividerColor.withValues(alpha: 0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Theme.of(context).dividerColor.withValues(alpha: 0.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppTheme.lGoldAction, width: 2),
      ),
      labelStyle: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7)),
      hintStyle: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.4)),
    );

    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
        backgroundColor: Theme.of(context).cardTheme.color,
        elevation: 0,
        title: Text(
          widget.sponsor == null
              ? AppLocalizations.of(context)!.adminNewSponsorTitle
              : AppLocalizations.of(context)!.adminEditSponsorTitle,
          style: TextStyle(color: Theme.of(context).textTheme.displayLarge?.color),
        ),
        iconTheme: IconThemeData(color: Theme.of(context).textTheme.bodyMedium?.color),
      ),
        body: _isSaving
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- Basic Info ---
                      _buildSectionTitle(AppLocalizations.of(context)!.basicInformation),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameController,
                        style: TextStyle(color: Theme.of(context).textTheme.displayLarge?.color),
                        decoration: inputDecoration.copyWith(
                          labelText: AppLocalizations.of(context)!.brandNameLabel,
                          hintText: AppLocalizations.of(context)!.adminBrandNameHint,
                          prefixIcon: Icon(Icons.abc, color: Theme.of(context).textTheme.bodyMedium?.color),
                        ),
                        validator: (value) => value == null || value.isEmpty
                            ? AppLocalizations.of(context)!.requiredField
                            : null,
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        initialValue: _selectedPlan,
                        dropdownColor: Theme.of(context).cardTheme.color,
                        style: TextStyle(color: Theme.of(context).textTheme.displayLarge?.color),
                        decoration: inputDecoration.copyWith(
                          labelText: AppLocalizations.of(context)!.planTitle,
                          prefixIcon:
                              const Icon(Icons.star, color: AppTheme.lGoldAction),
                        ),
                        items: [
                          DropdownMenuItem(
                              value: 'bronce', child: Text(AppLocalizations.of(context)!.bronzeLevel)),
                          DropdownMenuItem(
                              value: 'plata',
                              child: Text(AppLocalizations.of(context)!.silverLevel)),
                          DropdownMenuItem(
                              value: 'oro', child: Text(AppLocalizations.of(context)!.goldLevel)),
                        ],
                        onChanged: (val) =>
                            setState(() => _selectedPlan = val ?? 'bronce'),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Switch(
                            value: _isActive,
                            onChanged: (val) => setState(() => _isActive = val),
                            activeThumbColor: AppTheme.lGoldAction,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _isActive
                                ? AppLocalizations.of(context)!.activeVisibleInGame
                                : AppLocalizations.of(context)!.inactiveLabel,
                            style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // --- Images ---
                      _buildSectionTitle(AppLocalizations.of(context)!.imagesAndAssets),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context)!.merchandiseManagementSubtitle, // Reuse similar text or add new one
                        style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color, fontSize: 13),
                      ),
                      const SizedBox(height: 24),

                      _buildImagePicker(
                        label: AppLocalizations.of(context)!.adminBrandLogoLabel,
                        description: AppLocalizations.of(context)!.adminBrandLogoDesc,
                        type: 'logo',
                        file: _logoFile,
                        bytes: _logoBytes,
                        currentUrl: widget.sponsor?.logoUrl,
                        context: context,
                      ),
                      const SizedBox(height: 24),

                      _buildImagePicker(
                        label: AppLocalizations.of(context)!.adminAdBannerLabel,
                        description: AppLocalizations.of(context)!.adminAdBannerDesc,
                        type: 'banner',
                        file: _bannerFile,
                        bytes: _bannerBytes,
                        currentUrl: widget.sponsor?.bannerUrl,
                        context: context,
                      ),
                      const SizedBox(height: 12),

                      _buildFormatGuidelines(),
                      const SizedBox(height: 16),

                      _buildBannerPreview(
                        context: context,
                        name: _nameController.text.trim(),
                        bytes: _bannerBytes,
                        file: _bannerFile,
                        currentUrl: widget.sponsor?.bannerUrl,
                      ),
                      const SizedBox(height: 32),

                      // PNG ENFORCEMENT ALERT
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppTheme.warningOrange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppTheme.warningOrange, width: 1),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.warning_amber_rounded,
                                color: AppTheme.warningOrange, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!.adminCriticalRequirement,
                                    style: const TextStyle(
                                      color: AppTheme.warningOrange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      letterSpacing: 1.1,
                                    ),
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!.adminMinigamePngRequirement,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.9),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      _buildImagePicker(
                        label: AppLocalizations.of(context)!.adminMinigameAssetLabel,
                        description:
                            AppLocalizations.of(context)!.adminMinigameAssetDesc,
                        type: 'asset',
                        file: _assetFile,
                        bytes: _assetBytes,
                        currentUrl: widget.sponsor?.minigameAssetUrl,
                        context: context,
                      ),

                      const SizedBox(height: 48),

                      // --- Save Button ---
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _saveSponsor,
                          icon: const Icon(Icons.save),
                          label: Text(AppLocalizations.of(context)!.saveSponsor),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.lGoldAction,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppTheme.lGoldAction,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Divider(color: Theme.of(context).dividerColor.withValues(alpha: 0.1)),
      ],
    );
  }

  Widget _buildImagePicker({
    required String label,
    required String description,
    required String type,
    XFile? file,
    Uint8List? bytes,
    String? currentUrl,
    required BuildContext context,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: Theme.of(context).textTheme.displayLarge?.color, fontWeight: FontWeight.bold)),
        Text(description,
            style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color, fontSize: 12)),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => _pickImage(type),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.02),
              borderRadius: BorderRadius.circular(12),
              border:
                  Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.1), style: BorderStyle.solid),
            ),
            child: bytes != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.memory(bytes, fit: BoxFit.contain),
                  )
                : file != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: kIsWeb
                            ? Image.network(file.path, fit: BoxFit.contain)
                            : Image.file(File(file.path), fit: BoxFit.contain),
                      )
                    : currentUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child:
                                Image.network(currentUrl, fit: BoxFit.contain),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate,
                                  color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.3), size: 40),
                              const SizedBox(height: 8),
                              Text(AppLocalizations.of(context)!.adminTapToUpload,
                                  style: TextStyle(
                                      color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5))),
                            ],
                          ),
          ),
        ),
      ],
    );
  }

  Widget _buildFormatGuidelines() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.lGoldAction.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.lGoldAction.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.recommendedFormats,
            style: const TextStyle(
              color: AppTheme.lGoldAction,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.bannerGuideline,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.logoGuideline,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context)!.minigameAssetGuideline,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerPreview({
    required BuildContext context,
    required String name,
    Uint8List? bytes,
    XFile? file,
    String? currentUrl,
  }) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final ImageProvider? previewProvider = _buildPreviewImageProvider(
      bytes: bytes,
      file: file,
      currentUrl: currentUrl,
    );

    if (previewProvider == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.adminBannerPreviewTitle,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 86,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.2)),
              color: Theme.of(context).cardTheme.color,
            ),
            child: Text(
              AppLocalizations.of(context)!.adminUploadBannerToPreview,
              style: TextStyle(color: textColor?.withValues(alpha: 0.6), fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      );
    }

    final previewSponsor = (widget.sponsor ?? Sponsor(
      id: 'preview',
      name: name.isEmpty ? 'Marca' : name,
      planType: 'oro',
      isActive: true,
      createdAt: DateTime.now(),
    )).copyWith(
      name: name.isEmpty ? 'Marca' : name,
      bannerUrl: null,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.adminBannerPreviewTitle,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        SponsorBanner(
          sponsor: previewSponsor,
          bannerImageOverride: previewProvider,
        ),
      ],
    );
  }

  ImageProvider? _buildPreviewImageProvider({
    Uint8List? bytes,
    XFile? file,
    String? currentUrl,
  }) {
    if (bytes != null) return MemoryImage(bytes);
    if (file != null) {
      if (kIsWeb) {
        return NetworkImage(file.path);
      }
      return FileImage(File(file.path));
    }
    if (currentUrl != null && currentUrl.isNotEmpty) {
      return NetworkImage(currentUrl);
    }
    return null;
  }
}
