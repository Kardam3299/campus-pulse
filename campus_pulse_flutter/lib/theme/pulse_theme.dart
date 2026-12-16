import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Visual tokens and typography for Campus Pulse's nocturnal telemetry aesthetic.
class PulseColors {
  PulseColors._();

  static const Color bg = Color(0xFF080C14);
  static const Color surface = Color(0xFF101725);
  static const Color surfaceElevated = Color(0xFF172136);
  static const Color border = Color(0xFF25324D);
  static const Color borderBright = Color(0xFF384A70);

  static const Color textPrimary = Color(0xFFF3F6FC);
  static const Color textSecondary = Color(0xFF9FB0CC);
  static const Color textMuted = Color(0xFF647799);

  static const Color lime = Color(0xFFC8FF2E);
  static const Color cyan = Color(0xFF38BDF8);
  static const Color coral = Color(0xFFFF6B4A);
  static const Color amber = Color(0xFFFFBE3B);
  static const Color violet = Color(0xFFA78BFA);
  static const Color emerald = Color(0xFF34D399);

  static Color crowdColor(int crowdLevel) {
    if (crowdLevel >= 78) return coral;
    if (crowdLevel >= 50) return amber;
    if (crowdLevel >= 28) return lime;
    return cyan;
  }

  static String crowdLabel(int crowdLevel) {
    if (crowdLevel >= 78) return 'PACKED';
    if (crowdLevel >= 50) return 'LIVELY';
    if (crowdLevel >= 28) return 'SWEET SPOT';
    return 'CHILL';
  }
}

class SignalCategoryMeta {
  final String label;
  final String shortTag;
  final Color color;
  final IconData icon;

  const SignalCategoryMeta({
    required this.label,
    required this.shortTag,
    required this.color,
    required this.icon,
  });

  static SignalCategoryMeta of(SignalCategory category) {
    switch (category) {
      case SignalCategory.studySquad:
        return const SignalCategoryMeta(
          label: 'Study Squad',
          shortTag: 'STUDY',
          color: PulseColors.cyan,
          icon: Icons.groups_rounded,
        );
      case SignalCategory.freePerks:
        return const SignalCategoryMeta(
          label: 'Free Perks',
          shortTag: 'PERKS',
          color: PulseColors.lime,
          icon: Icons.local_pizza_rounded,
        );
      case SignalCategory.spotAlert:
        return const SignalCategoryMeta(
          label: 'Spot Alert',
          shortTag: 'SPOTS',
          color: PulseColors.emerald,
          icon: Icons.event_seat_rounded,
        );
      case SignalCategory.jamSession:
        return const SignalCategoryMeta(
          label: 'Jam / Hangout',
          shortTag: 'VIBE',
          color: PulseColors.violet,
          icon: Icons.music_note_rounded,
        );
      case SignalCategory.helpNeeded:
        return const SignalCategoryMeta(
          label: 'Quick SOS',
          shortTag: 'HELP',
          color: PulseColors.coral,
          icon: Icons.bolt_rounded,
        );
    }
  }
}

class PulseTheme {
  PulseTheme._();

  static ThemeData buildDarkTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    final bodyText = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: PulseColors.textPrimary,
      displayColor: PulseColors.textPrimary,
    );

    return base.copyWith(
      scaffoldBackgroundColor: PulseColors.bg,
      colorScheme: const ColorScheme.dark(
        primary: PulseColors.lime,
        onPrimary: Color(0xFF0A1000),
        secondary: PulseColors.cyan,
        onSecondary: Color(0xFF00131C),
        surface: PulseColors.surface,
        onSurface: PulseColors.textPrimary,
        error: PulseColors.coral,
        onError: Colors.white,
        outline: PulseColors.border,
      ),
      textTheme: bodyText,
      cardTheme: CardThemeData(
        color: PulseColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: PulseColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PulseColors.surfaceElevated,
        hintStyle: const TextStyle(color: PulseColors.textMuted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: PulseColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: PulseColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: PulseColors.lime, width: 1.5),
        ),
      ),
    );
  }

  static TextStyle display(double size, {Color? color, FontWeight? weight}) {
    return GoogleFonts.bricolageGrotesque(
      fontSize: size,
      fontWeight: weight ?? FontWeight.w700,
      color: color ?? PulseColors.textPrimary,
      letterSpacing: -0.4,
    );
  }

  static TextStyle mono(double size, {Color? color, FontWeight? weight}) {
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      fontWeight: weight ?? FontWeight.w600,
      color: color ?? PulseColors.textPrimary,
    );
  }
}

String formatRelativeTime(DateTime utcTime) {
  final diff = DateTime.now().toUtc().difference(utcTime.toUtc());
  if (diff.inSeconds < 45) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return '${diff.inDays}d ago';
}

String formatTimeRemaining(DateTime utcExpiresAt) {
  final diff = utcExpiresAt.toUtc().difference(DateTime.now().toUtc());
  if (diff.isNegative) return 'expired';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m left';
  final hours = diff.inHours;
  final mins = diff.inMinutes % 60;
  return mins == 0 ? '${hours}h left' : '${hours}h ${mins}m left';
}
