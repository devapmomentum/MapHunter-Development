/// Resultado de usar un poder.
enum PowerUseResultType { success, reflected, error }

/// Respuesta detallada del uso de un poder.
class PowerUseResponse {
  final PowerUseResultType result;
  final bool wasReturned;
  final String? returnedByName;
  final bool stealFailed;
  final String? stealFailReason;
  final bool blockedByShield;
  final bool gifted;
  final String? errorMessage;

  PowerUseResponse({
    required this.result,
    this.wasReturned = false,
    this.returnedByName,
    this.stealFailed = false,
    this.stealFailReason,
    this.blockedByShield = false,
    this.gifted = false,
    this.errorMessage,
  });

  factory PowerUseResponse.success() => PowerUseResponse(
        result: PowerUseResultType.success,
      );
  
  factory PowerUseResponse.blocked() => PowerUseResponse(
        result: PowerUseResultType.success, // Technically success execution, but blocked effect
        blockedByShield: true,
      );

  factory PowerUseResponse.reflected(String byName) => PowerUseResponse(
        result: PowerUseResultType.reflected,
        wasReturned: true,
        returnedByName: byName,
      );

  factory PowerUseResponse.error(String message) => PowerUseResponse(
        result: PowerUseResultType.error,
        errorMessage: message,
      );

  static PowerUseResponse fromRpcResponse(dynamic response) {
    print("DEBUG: PowerUseResponse raw: $response");
    if (response is Map) {
      // 1. Check for explicit error
      if (response['success'] == false) {
        final error = response['error'];
         if (error == 'unauthorized') return PowerUseResponse.error("You don't have permission to use this power");
         if (error == 'target_invisible') return PowerUseResponse.error('The target is invisible!');
         if (error == 'shield_already_active') return PowerUseResponse.error('The shield is already active!');
         if (error == 'target_already_protected') return PowerUseResponse.error('The target is already protected!');
         if (error == 'target_inventory_full') {
           final slug = response['power_slug']?.toString() ?? '';
           final maxQty = response['max_qty']?.toString() ?? '3';
           final powerName = _powerSlugToName(slug);
           return PowerUseResponse.error('The player already has the maximum ($maxQty) of $powerName in their inventory!');
         }
         return PowerUseResponse.error(error?.toString() ?? 'Unknown error');
      }
      
      // 2. Check for blocked
      if (response['blocked'] == true) {
        return PowerUseResponse.blocked();
      }

      // 3. Check for returned
      if (response['returned'] == true) {
        return PowerUseResponse.reflected(response['returned_by_name'] ?? 'A rival');
      }

      // 3.1 Check for gifted
      if (response['gifted'] == true) {
        return PowerUseResponse(
            result: PowerUseResultType.success,
            gifted: true,
        );
      }

      // 4. Check for steal fail
      if (response['stolen'] == false && response['reason'] == 'target_no_lives') {
        return PowerUseResponse(
          result: PowerUseResultType.success,
          stealFailed: true,
          stealFailReason: 'target_no_lives',
        );
      }
    }

    // 5. Handle scalars (bool, string, int) or default success
    if (response is bool && response == false) return PowerUseResponse.error('Power execution failed');
    
    return PowerUseResponse.success();
  }
}

  /// Maps a power slug to a user-friendly name.
  String _powerSlugToName(String slug) {
    switch (slug) {
      case 'shield': return 'Shield';
      case 'return': return 'Return';
      case 'invisibility': return 'Invisibility';
      case 'freeze': return 'Freeze';
      case 'black_screen': return 'Black Screen';
      case 'life_steal': return 'Life Steal';
      case 'blur_screen': return 'Blur Screen';
      default: return slug;
    }
  }

/// Información de rivales para broadcast de poderes.
class RivalInfo {
  final String gamePlayerId;
  RivalInfo(this.gamePlayerId);
}
