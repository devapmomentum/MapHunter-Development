import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../auth/providers/player_provider.dart';
import '../providers/event_provider.dart';
import '../../layouts/screens/home_screen.dart';

/// Lista las competencias PRIVADAS a las que el usuario está unido.
/// Permite reentrar a las activas/en espera y ver al ganador de las recién
/// finalizadas (estas se eliminan automáticamente 1 hora después de terminar).
class MyPrivateCompetitionsScreen extends StatefulWidget {
  const MyPrivateCompetitionsScreen({super.key});

  @override
  State<MyPrivateCompetitionsScreen> createState() =>
      _MyPrivateCompetitionsScreenState();
}

class _MyPrivateCompetitionsScreenState
    extends State<MyPrivateCompetitionsScreen> {
  static const Color _accent = Color(0xFF9D4EDD); // Morado (identidad local)

  late Future<List<Map<String, dynamic>>> _future;
  String? _enteringId;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<List<Map<String, dynamic>>> _load() {
    return context.read<EventProvider>().getMyPrivateCompetitions();
  }

  Future<void> _refresh() async {
    final data = await _load();
    if (mounted) setState(() => _future = Future.value(data));
  }

  Future<void> _enter(Map<String, dynamic> comp) async {
    final id = comp['id'] as String;
    setState(() => _enteringId = id);
    try {
      final event = await context.read<EventProvider>().ensureEventLoaded(id);
      if (!mounted) return;
      if (event == null) {
        setState(() => _enteringId = null);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Esta competencia ya no está disponible.'),
            backgroundColor: AppTheme.dangerRed,
          ),
        );
        _refresh();
        return;
      }
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => HomeScreen(eventId: id)),
      ).then((_) {
        if (mounted) {
          setState(() => _enteringId = null);
          _refresh();
        }
      });
    } catch (_) {
      if (mounted) setState(() => _enteringId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final isDarkMode = Provider.of<PlayerProvider>(context).isDarkMode;
    final bgImage = isDarkMode
        ? 'assets/images/fotogrupalnoche.png' // 🌙 Noche
        : 'assets/images/personajesgrupal.png'; // ☀️ Día

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(bgImage, fit: BoxFit.cover, alignment: Alignment.center),
          Container(color: Colors.black.withOpacity(0.6)),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: topPadding > 0 ? 0 : 8),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const Expanded(
                        child: Text(
                          'MIS COMPETENCIAS',
                          style: TextStyle(
                            fontFamily: 'Orbitron',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _accent,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.white70),
                        onPressed: _refresh,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<List<Map<String, dynamic>>>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                            child: CircularProgressIndicator(color: _accent));
                      }
                      final items = snapshot.data ?? const [];
                      if (items.isEmpty) return _emptyState();
                      return RefreshIndicator(
                        color: _accent,
                        onRefresh: _refresh,
                        child: ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding:
                              const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (_, i) => _card(items[i]),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.groups_outlined,
                      size: 64, color: _accent.withOpacity(0.7)),
                  const SizedBox(height: 16),
                  const Text(
                    'No estás en ninguna competencia',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Crea una competencia privada o únete con un PIN para verla aquí.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white60, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(Map<String, dynamic> comp) {
    final status = (comp['status'] ?? 'pending') as String;
    final title = (comp['title'] ?? 'Competencia') as String;
    final pin = (comp['pin'] ?? '') as String;
    final count = (comp['participant_count'] as num?)?.toInt() ?? 0;
    final isOwner = comp['is_owner'] == true;
    final winnerName = comp['winner_name'] as String?;
    final isCompleted = status == 'completed';
    final isEntering = _enteringId == comp['id'];

    final (Color statusColor, String statusLabel, IconData statusIcon) =
        switch (status) {
      'active' => (AppTheme.successGreen, 'EN CURSO', Icons.bolt),
      'completed' => (Colors.white54, 'FINALIZADA', Icons.emoji_events),
      _ => (AppTheme.warningOrange, 'EN ESPERA', Icons.hourglass_top),
    };

    return GestureDetector(
      onTap: isEntering
          ? null
          : () {
              HapticFeedback.selectionClick();
              _enter(comp);
            },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0D0F).withOpacity(0.55),
              borderRadius: BorderRadius.circular(18),
              border:
                  Border.all(color: statusColor.withOpacity(0.5), width: 1.2),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: statusColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: statusColor.withOpacity(0.6)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(statusIcon,
                                    size: 12, color: statusColor),
                                const SizedBox(width: 4),
                                Text(statusLabel,
                                    style: TextStyle(
                                        color: statusColor,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5)),
                              ],
                            ),
                          ),
                          if (isOwner) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.star,
                                size: 13, color: AppTheme.lGoldAction),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      if (isCompleted) ...[
                        Text(
                          winnerName != null && winnerName.isNotEmpty
                              ? '🏆 Ganador: $winnerName'
                              : '🏆 Ver resultados',
                          style: const TextStyle(
                              color: AppTheme.lGoldAction, fontSize: 13),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Se eliminará pronto (1 h tras finalizar).',
                          style: TextStyle(
                              color: Colors.white38, fontSize: 11),
                        ),
                      ] else
                        Row(
                          children: [
                            const Icon(Icons.people,
                                size: 13, color: Colors.white54),
                            const SizedBox(width: 4),
                            Text('$count participantes',
                                style: const TextStyle(
                                    color: Colors.white60, fontSize: 12)),
                            if (pin.isNotEmpty) ...[
                              const SizedBox(width: 10),
                              const Icon(Icons.vpn_key,
                                  size: 12, color: Colors.white54),
                              const SizedBox(width: 4),
                              Text(pin,
                                  style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 12,
                                      letterSpacing: 1)),
                            ],
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                isEntering
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: _accent))
                    : Icon(
                        isCompleted
                            ? Icons.visibility
                            : Icons.arrow_forward_ios,
                        color: statusColor.withOpacity(0.7),
                        size: isCompleted ? 18 : 14,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
