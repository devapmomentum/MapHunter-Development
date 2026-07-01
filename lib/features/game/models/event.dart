import 'package:latlong2/latlong.dart';

class GameEvent {
  final String id;
  final dynamic title; // String or Map<String, dynamic>
  final dynamic description; // String or Map<String, dynamic>
  final String locationName;
  final double latitude;
  final double longitude;
  final DateTime date;
  final String createdByAdminId;
  final String imageUrl;
  final String clue; // <--- CAMBIO: Ahora es obligatorio (Pista de victoria)
  final int maxParticipants;
  final String pin;
  final String status; // Status: 'pending', 'active', 'completed'
  final DateTime? completedAt;
  final String? winnerId;
  final String type;
  final int entryFee;
  final int currentParticipants;
  final int
      configuredWinners; // NEW: Controls how many people get prizes (1, 2, or 3)
  final int pot; // NEW: Total accumulated pot from DB
  final Map<String, dynamic> spectatorConfig; // NEW: Spectator pricing
  final int betTicketPrice; // NEW: Price per bet
  final bool sponsorsEnabled; // Pool-based sponsor rotation
  final bool sponsorsSelective; // Only selected sponsors for this event
  final Map<String, int> storePrices; // NEW: Custom prices for this event
  final bool isAutomated; // TRUE = created by automation, auto-starts without admin

  // --- MODO COMPETENCIA PRIVADA ---
  final bool isPrivate; // TRUE = torneo cerrado, oculto de feeds globales
  final int? selectedCluesCount; // Pistas elegidas por el creador
  final List<String>
      allowedMinigames; // PuzzleType.dbValue habilitados (resto con candado)

  /// Modo de tienda para competencias privadas: 'online' | 'presencial'.
  /// - 'online'     => se entra a la tienda directo (sin QR), como evento online.
  /// - 'presencial' => se entra a la tienda escaneando el QR de tienda físico.
  /// NULL para eventos públicos (siguen el modo del selector de modo).
  final String? storeMode;

  GameEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.locationName,
    required this.latitude,
    required this.longitude,
    required this.date,
    required this.createdByAdminId,
    required this.clue, // <--- CAMBIO: Ahora es 'required'
    this.imageUrl = '',
    this.maxParticipants = 0,
    this.pin = '',
    this.status = 'pending',
    this.completedAt,
    this.winnerId,
    this.type = 'on_site',
    this.entryFee = 0,
    this.currentParticipants = 0,
    this.configuredWinners = 3,
    this.pot = 0, // NEW: Initialize
    this.spectatorConfig = const {}, // NEW
    this.betTicketPrice = 100, // NEW
    this.sponsorsEnabled = false,
    this.sponsorsSelective = false,
    this.storePrices = const {}, // NEW
    this.isAutomated = false,
    this.isPrivate = false,
    this.selectedCluesCount,
    this.allowedMinigames = const ['slidingPuzzle', 'ticTacToe', 'emojiMovie'],
    this.storeMode,
  });

  /// Indica si un minijuego (por su PuzzleType.dbValue) está permitido en este
  /// evento. Para eventos públicos/no privados todos están permitidos.
  bool isMinigameAllowed(String puzzleDbValue) {
    if (!isPrivate) return true;
    if (allowedMinigames.isEmpty) return true;
    return allowedMinigames.contains(puzzleDbValue);
  }

  LatLng get location => LatLng(latitude, longitude);

  bool get isCompleted => status == 'completed';
  bool get isActive => status == 'active';
  bool get isPending => status == 'pending';

  String getLocalizedTitle(String locale) {
    if (title is Map) {
      return title[locale] ?? title['es'] ?? title['en'] ?? '';
    }
    return title.toString();
  }

  String getLocalizedDescription(String locale) {
    if (description is Map) {
      return description[locale] ?? description['es'] ?? description['en'] ?? '';
    }
    return description.toString();
  }

  factory GameEvent.fromJson(Map<String, dynamic> json) {
    return GameEvent(
      id: json['id'] as String,
      title: json['title'],
      description: json['description'],
      locationName: json['location_name'] ?? '',
      latitude: (json['latitude'] is num)
          ? (json['latitude'] as num).toDouble()
          : 0.0,
      longitude: (json['longitude'] is num)
          ? (json['longitude'] as num).toDouble()
          : 0.0,
      date: DateTime.parse(json['date']),
      createdByAdminId: json['created_by_admin_id'] ?? '',
      clue: json['clue'] ?? '',
      imageUrl: json['image_url'] ?? '',
      maxParticipants: (json['max_participants'] as num?)?.toInt() ?? 0,
      pin: json['pin'] ?? '',
      status: json['status'] ?? 'pending',
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
      winnerId: json['winner_id'],
      type: json['type'] ?? 'on_site',
      entryFee: (json['entry_fee'] as num?)?.toInt() ?? 0,
      currentParticipants: (json['current_participants'] as num?)?.toInt() ?? 0,
      configuredWinners: (json['configured_winners'] as num?)?.toInt() ?? 3,
      pot: (json['pot'] as num?)?.toInt() ?? 0, // NEW: Read from DB
      spectatorConfig: json['spectator_config'] != null
          ? Map<String, dynamic>.from(json['spectator_config'])
          : {}, // NEW
      betTicketPrice: (json['bet_ticket_price'] as num?)?.toInt() ?? 100, // NEW
      sponsorsEnabled: (json['sponsors_enabled'] as bool?) ?? false,
      sponsorsSelective: (json['sponsors_selective'] as bool?) ?? false,
      storePrices: (json['store_prices'] as Map<String, dynamic>?)?.map(
            (k, v) => MapEntry(k, (v as num).toInt()),
          ) ??
          {}, // NEW
      isAutomated: (json['is_automated'] as bool?) ?? false,
      isPrivate: (json['is_private'] as bool?) ?? false,
      selectedCluesCount: (json['selected_clues_count'] as num?)?.toInt(),
      allowedMinigames: _parseAllowedMinigames(json['allowed_minigames']),
      storeMode: json['store_mode'] as String?,
    );
  }

  static List<String> _parseAllowedMinigames(dynamic raw) {
    if (raw is List) {
      return raw.map((e) => e.toString()).toList();
    }
    return const ['slidingPuzzle', 'ticTacToe', 'emojiMovie'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location_name': locationName,
      'latitude': latitude,
      'longitude': longitude,
      'date': date.toIso8601String(),
      'created_by_admin_id': createdByAdminId,
      'clue': clue,
      'image_url': imageUrl,
      'max_participants': maxParticipants,
      'pin': pin,
      'status': status,
      'completed_at': completedAt?.toIso8601String(),
      'winner_id': winnerId,
      'type': type,
      'entry_fee': entryFee,
      'current_participants': currentParticipants,
      'configured_winners': configuredWinners, // NEW
      'pot': pot, // NEW: Include pot in serialization
      'spectator_config': spectatorConfig, // NEW
      'sponsors_enabled': sponsorsEnabled,
      'sponsors_selective': sponsorsSelective,
      'store_prices': storePrices, // NEW
      'is_automated': isAutomated,
      'is_private': isPrivate,
      'selected_clues_count': selectedCluesCount,
      'allowed_minigames': allowedMinigames,
      'store_mode': storeMode,
    };
  }

  GameEvent copyWith({
    String? id,
    dynamic title,
    dynamic description,
    String? locationName,
    double? latitude,
    double? longitude,
    DateTime? date,
    String? createdByAdminId,
    String? imageUrl,
    String? clue,
    int? maxParticipants,
    String? pin,
    String? status,
    DateTime? completedAt,
    String? winnerId,
    String? type,
    int? entryFee,
    int? currentParticipants,
    int? configuredWinners,
    int? pot,
    Map<String, dynamic>? spectatorConfig,
    int? betTicketPrice,
    bool? sponsorsEnabled,
    Map<String, int>? storePrices,
    bool? isAutomated,
    bool? sponsorsSelective,
    bool? isPrivate,
    int? selectedCluesCount,
    List<String>? allowedMinigames,
    String? storeMode,
  }) {
    return GameEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      locationName: locationName ?? this.locationName,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      date: date ?? this.date,
      createdByAdminId: createdByAdminId ?? this.createdByAdminId,
      clue: clue ?? this.clue,
      imageUrl: imageUrl ?? this.imageUrl,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      pin: pin ?? this.pin,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      winnerId: winnerId ?? this.winnerId,
      type: type ?? this.type,
      entryFee: entryFee ?? this.entryFee,
      currentParticipants: currentParticipants ?? this.currentParticipants,
      configuredWinners: configuredWinners ?? this.configuredWinners,
      pot: pot ?? this.pot,
      spectatorConfig: spectatorConfig ?? this.spectatorConfig,
      betTicketPrice: betTicketPrice ?? this.betTicketPrice,
      sponsorsEnabled: sponsorsEnabled ?? this.sponsorsEnabled,
      sponsorsSelective: sponsorsSelective ?? this.sponsorsSelective,
      storePrices: storePrices ?? this.storePrices,
      isAutomated: isAutomated ?? this.isAutomated,
      isPrivate: isPrivate ?? this.isPrivate,
      selectedCluesCount: selectedCluesCount ?? this.selectedCluesCount,
      allowedMinigames: allowedMinigames ?? this.allowedMinigames,
      storeMode: storeMode ?? this.storeMode,
    );
  }
}
