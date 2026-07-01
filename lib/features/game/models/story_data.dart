import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class StoryMoment {
  final String Function(BuildContext) titleBuilder;
  final String Function(BuildContext) subtitleBuilder;
  final String Function(BuildContext) descriptionBuilder;
  final IconData icon;
  final List<Color> gradient;

  StoryMoment({
    required this.titleBuilder,
    required this.subtitleBuilder,
    required this.descriptionBuilder,
    required this.icon,
    required this.gradient,
  });

  String getTitle(BuildContext context) => titleBuilder(context);
  String getSubtitle(BuildContext context) => subtitleBuilder(context);
  String getDescription(BuildContext context) => descriptionBuilder(context);
}

class StoryData {
  static final List<StoryMoment> moments = [
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle1,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle1,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc1,
      icon: Icons.extension,
      gradient: [const Color(0xFF3B82F6), const Color(0xFF06B6D4)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle2,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle2,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc2,
      icon: Icons.lock_open,
      gradient: [const Color(0xFF06B6D4), const Color(0xFF10B981)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle3,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle3,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc3,
      icon: Icons.history_edu,
      gradient: [const Color(0xFF10B981), const Color(0xFF84CC16)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle4,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle4,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc4,
      icon: Icons.warning_amber,
      gradient: [const Color(0xFF84CC16), const Color(0xFFF59E0B)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle5,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle5,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc5,
      icon: Icons.cable,
      gradient: [const Color(0xFFF59E0B), const Color(0xFFEF4444)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle6,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle6,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc6,
      icon: Icons.palette,
      gradient: [const Color(0xFFEF4444), const Color(0xFFEC4899)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle7,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle7,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc7,
      icon: Icons.visibility,
      gradient: [const Color(0xFFEC4899), const Color(0xFFD946EF)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle8,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle8,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc8,
      icon: Icons.settings_suggest,
      gradient: [const Color(0xFFD946EF), const Color(0xFF8B5CF6)],
    ),
    StoryMoment(
      titleBuilder: (context) => AppLocalizations.of(context)!.storyTitle9,
      subtitleBuilder: (context) => AppLocalizations.of(context)!.storySubtitle9,
      descriptionBuilder: (context) => AppLocalizations.of(context)!.storyDesc9,
      icon: Icons.flash_on,
      gradient: [const Color(0xFF8B5CF6), const Color(0xFF6366F1)],
    ),
  ];
}
