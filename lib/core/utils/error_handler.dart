import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/services/auth_service.dart';
import '../../l10n/app_localizations.dart';

class ErrorHandler {
  static String getFriendlyErrorMessage(Object error, AppLocalizations l10n) {
    if (error is AuthUserException) {
      return error.message;
    }

    if (error is SocketException) {
      return l10n.errorNetwork;
    }

    // FunctionException: extract the friendly message from details['error']
    // instead of showing the raw exception toString.
    if (error is FunctionException) {
      if (error.status == 409 || error.toString().contains('409')) {
        return l10n.errorEmailRegistered;
      }
      final details = error.details;
      if (details is Map && details['error'] is String) {
        final serverMsg = details['error'] as String;
        // The server already sends a user-friendly message, return it directly
        return serverMsg;
      }
    }

    final String message = error.toString().toLowerCase();

    // Errores de Registro / Código 409
    if (message.contains('409') || 
        message.contains('conflict') || 
        message.contains('already exists')) {
      return l10n.errorEmailRegistered;
    }

    // Errores de conexión / Red
    if (message.contains('socketexception') || 
        message.contains('failed host lookup') || 
        message.contains('connection refused') ||
        message.contains('network is unreachable')) {
      return l10n.errorNetwork;
    }

    // Errores de Login
    if (message.contains('invalid login credentials') || 
        message.contains('invalid_grant') ||
        message.contains('invalid_credentials') ||
        message.contains('wrong password') || 
        message.contains('invalid email or password')) {
      return l10n.errorInvalidCredentials;
    }

    if (message.contains('user not found')) {
      return l10n.errorUserNotFound;
    }

    // Errores de Registro
    if (message.contains('user already registered') || 
        message.contains('unique violation')) {
      return l10n.errorEmailRegistered;
    }
    if (message.contains('profiles_id_fkey') || 
        message.contains('foreign key constraint')) {
      return l10n.errorEmailRegistered;
    }
    if (message.contains('is invalid') && message.contains('email')) {
      return l10n.errorEmailRegistered;
    }
    
    if (message.contains('password should be at least')) {
        return l10n.errorPasswordTooShort;
    }
    
    if (message.contains('422') || message.contains('different from the old password')) {
        return l10n.errorPasswordSameAsOld;
    }

    // Errores de Baneo
    if (message.contains('suspendida') || 
        message.contains('banned') || 
        message.contains('bloqueada')) {
      return l10n.errorAccountSuspended;
    }

    // Mensaje por defecto (limpiamos un poco el mensaje técnico si es posible)
    if (message.contains('exception:')) {
      return message.split('exception:').last.trim();
    }

    return l10n.errorUnexpected(message);
  }
}
