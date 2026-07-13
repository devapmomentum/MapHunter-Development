import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/models/player.dart';
import '../../../l10n/app_localizations.dart';
import 'package:map_hunter/features/game/providers/game_provider.dart';
import 'package:map_hunter/features/auth/providers/player_provider.dart';
import '../../mall/models/power_item.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../core/providers/app_mode_provider.dart'; // IMPORT AGREGADO
import '../widgets/inventory_item_card.dart';
import '../../mall/screens/mall_screen.dart';
import '../../mall/screens/store_detail_screen.dart'; // IMPORT AGREGADO
import '../../mall/models/mall_store.dart'; // IMPORT AGREGADO
import '../../mall/providers/store_provider.dart'; // IMPORT AGREGADO PARA PRECIOS CUSTOM
import '../../../shared/utils/game_ui_utils.dart';
import '../../game/providers/power_interfaces.dart';
import '../../../shared/widgets/animated_cyber_background.dart';
import '../../../shared/widgets/loading_indicator.dart';
import '../../../shared/widgets/coin_image.dart';
// PowerSwipeAction se mantiene disponible pero no se usa en este flujo simplificado

class InventoryScreen extends StatefulWidget {
  final String? eventId;
  const InventoryScreen({super.key, this.eventId});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  bool _isLoading = false;

  bool get isDarkMode =>
      Provider.of<PlayerProvider>(context, listen: false).isDarkMode;
  Color get currentCard =>
      isDarkMode ? AppTheme.dSurface1 : Colors.white.withOpacity(0.9);
  Color get currentText => isDarkMode ? Colors.white : AppTheme.dSurface0;
  Color get currentTextSec => isDarkMode ? Colors.white70 : Colors.black54;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchInventory();
    });
  }

  @override
  void didUpdateWidget(InventoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.eventId != oldWidget.eventId) {
      _fetchInventory();
    }
  }

  Future<void> _fetchInventory() async {
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    final player = playerProvider.currentPlayer;

    final eventId = widget.eventId ?? gameProvider.currentEventId;

    if (player != null && eventId != null) {
      await playerProvider.fetchInventory(player.userId, eventId);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = true; // FORCE DARK MODE for cyberpunk aesthetic
    final playerProvider = Provider.of<PlayerProvider>(context);

    // Dynamic colors
    final Color currentSurface = const Color(0xFF151517);
    final Color currentText = Colors.white;
    final Color currentTextSec = Colors.white70;

    final player = playerProvider.currentPlayer;

    if (player == null) {
      return const Scaffold(
        backgroundColor: Color(0xFF151517),
        body: Center(
          child: LoadingIndicator(),
        ),
      );
    }

    // Agrupar items repetidos
    final Map<String, int> inventoryCounts = {};
    for (var itemId in player.inventory) {
      inventoryCounts[itemId] = (inventoryCounts[itemId] ?? 0) + 1;
    }
    final uniqueItems = inventoryCounts.keys.toList()..sort();

    final isDayNightMode = playerProvider.isDarkMode;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          AnimatedCyberBackground(
            showBackgroundBase: false,
            showParticles: false,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    isDayNightMode 
                        ? 'assets/images/fotogrupalnoche.png' 
                        : 'assets/images/personajesgrupal.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
                SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Column(
                        children: [
                          // Header
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppLocalizations.of(context)!.inventory,
                                        style: TextStyle(
                                          color: currentText,
                                          fontSize: 28,
                                          fontWeight: FontWeight.w900,
                                          fontFamily: 'Orbitron',
                                          letterSpacing: 1.5,
                                          shadows: [
                                            Shadow(
                                              color: Colors.black,
                                              blurRadius: 10,
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF151517),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                color: AppTheme.accentGold
                                                    .withOpacity(0.8),
                                                width: 1.5,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  blurRadius: 8,
                                                  spreadRadius: 2,
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(
                                                    Icons.monetization_on,
                                                    size: 16,
                                                    color: AppTheme.accentGold),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${player.coins}',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: currentText,
                                                    fontFamily: 'Orbitron',
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                        sigmaX: 10, sigmaY: 10),
                                    child: Container(
                                      padding: const EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF0D0D0F)
                                            .withOpacity(0.85),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: AppTheme.secondaryPink
                                              .withOpacity(0.6),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(13),
                                          border: Border.all(
                                            color: AppTheme.secondaryPink
                                                .withOpacity(0.2),
                                            width: 1,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            const Icon(
                                              Icons.inventory_2,
                                              color: AppTheme.secondaryPink,
                                              size: 28,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${player.inventory.length}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: currentText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Inventory items grid with RefreshIndicator support even when empty
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: _fetchInventory,
                              color: AppTheme.accentGold,
                              backgroundColor: const Color(0xFF151517),
                              child: player.inventory.isEmpty
                                  ? SingleChildScrollView(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      child: SizedBox(
                                        height: constraints.maxHeight - 150,
                                        child: _buildEmptyState(context),
                                      ),
                                    )
                                  : GridView.builder(
                                      physics:
                                          const AlwaysScrollableScrollPhysics(),
                                      padding: const EdgeInsets.all(16),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 12,
                                        mainAxisSpacing: 12,
                                        childAspectRatio: 0.85,
                                      ),
                                      itemCount: uniqueItems.length,
                                      itemBuilder: (context, index) {
                                        final itemId = uniqueItems[index];
                                        final count =
                                            inventoryCounts[itemId] ?? 1;

                                        // Lookup definition robustly using our helper
                                        final itemDef = PowerItem.fromId(
                                          itemId,
                                          customItems: playerProvider.shopItems,
                                        );

                                        final effectProvider =
                                            Provider.of<PowerEffectReader>(
                                                context);

                                        final isDefensive = [
                                          'shield',
                                          'invisibility',
                                          'return'
                                        ].contains(itemDef.id);

                                        bool isActive = false;
                                        bool isDisabled = false;
                                        String? disabledLabel;

                                        if (isDefensive) {
                                          isActive = effectProvider
                                              .isEffectActive(itemDef.id);
                                          if (!isActive) {
                                            if (!effectProvider
                                                .canActivateDefensePower(
                                                    itemDef.id)) {
                                              isDisabled = true;
                                              disabledLabel = AppLocalizations.of(context)!.defenseInUse;
                                            }
                                          }
                                        }

                                        return InventoryItemCard(
                                          item: itemDef,
                                          count: count,
                                          isActive: isActive,
                                          isDisabled: isDisabled,
                                          disabledLabel: disabledLabel,
                                          onUse: () => _handleItemUse(
                                              context, itemDef, player.id),
                                        );
                                      },
                                    ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ), // Added comma explicitly

          if (_isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: LoadingIndicator(),
              ),
            ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 80.0),
        child: FloatingActionButton.extended(
          onPressed: () async {
            final isOnline =
                Provider.of<AppModeProvider>(context, listen: false)
                    .isStoreOnline;

            if (isOnline) {
              final gameProvider =
                  Provider.of<GameProvider>(context, listen: false);
              final eventId = widget.eventId ?? gameProvider.currentEventId;

              if (eventId == null) return;

              setState(() => _isLoading = true);
              try {
                // Fetch the actual stores for this event to find custom prices
                final storeProvider =
                    Provider.of<StoreProvider>(context, listen: false);
                await storeProvider.fetchStores(eventId);

                // Use the first store found (likely "Tienda Global") or fallback to virtual
                MallStore targetStore;
                if (storeProvider.stores.isNotEmpty) {
                  targetStore = storeProvider.stores.first;
                } else {
                  targetStore = MallStore(
                    id: 'virtual_global',
                    eventId: eventId,
                    name: AppLocalizations.of(context)!.globalStoreName,
                    description:
                        AppLocalizations.of(context)!.globalStoreDesc,
                    imageUrl: 'asset/images/personajesgrupal.png',
                    qrCodeData: 'SKIP_QR',
                    products: [],
                  );
                }

                if (mounted) {
                  Navigator.push(
                      context,
                      SmoothPageRoute(
                          builder: (_) =>
                              StoreDetailScreen(store: targetStore)));
                }
              } catch (e) {
                if (mounted) {
                  _showSnackBar('${AppLocalizations.of(context)!.errorTitle} ${AppLocalizations.of(context)!.errorLoadingStore}: $e', Colors.red);
                }
              } finally {
                if (mounted) setState(() => _isLoading = false);
              }
            } else {
              // MODO PRESENCIAL: Flujo normal (Lista de Tiendas -> QR)
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const MallScreen()));
            }
          },
          label: Text(Provider.of<AppModeProvider>(context).isStoreOnline
              ? AppLocalizations.of(context)!.mall
              : AppLocalizations.of(context)!.goToMall),
          icon: const Icon(Icons.store),
          backgroundColor: AppTheme.accentGold,
          foregroundColor:
              Colors.black, // Ensure text is visible on gold background
        ),
      ),
    );
  }

  /// Lógica centralizada para usar items (Ataque vs Defensa)
  Future<void> _handleItemUse(
      BuildContext context, PowerItem item, String myPlayerId) async {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    final effectProvider =
        Provider.of<PowerEffectManager>(context, listen: false);
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);
    final myGamePlayerId = playerProvider.currentPlayer?.gamePlayerId;

    debugPrint('InventoryScreen: _handleItemUse called for ${item.id}');
    if (myGamePlayerId == null)
      debugPrint('InventoryScreen: ⚠️ myGamePlayerId is NULL');

    // Lista de IDs considerados ofensivos/sabotaje
    // Lo ideal es mover esto a una propiedad `isOffensive` en tu modelo PowerItem
    final offensiveItems = [
      'freeze',
      'black_screen',
      'life_steal',
      'blur_screen'
    ];
    final isOffensive = offensiveItems.contains(item.id);

    // Requisito: blur_screen NO debe pedir seleccionar rival.
    // Se envía a todos los rivales del evento (excluyéndote a ti mismo).
    // Internamente, el provider envía el ataque global y no requiere target real.
    if (item.id == 'blur_screen') {
      try {
        if (myGamePlayerId == null || myGamePlayerId.isEmpty) {
          showGameSnackBar(
            context,
            title: AppLocalizations.of(context)!.noGamePlayerIdTitle,
            message: AppLocalizations.of(context)!.noGamePlayerIdMessage,
            isError: true,
          );
          return;
        }

        await _executePower(
          item,
          myGamePlayerId,
          AppLocalizations.of(context)!.allRivals,
          isOffensive: true,
          effectProvider: effectProvider,
          gameProvider: gameProvider,
        );
      } catch (e) {
        debugPrint('Error enviando blur_screen a todos: $e');
        if (!mounted) return; // Prevent context usage after dispose
        showGameSnackBar(
          context,
          title: AppLocalizations.of(context)!.errorTitle,
          message: AppLocalizations.of(context)!.errorSendingBlur(e.toString()),
          isError: true,
        );
      }
      return;
    }

    if (isOffensive) {
      try {
        // --- MODO ATAQUE: SELECCIONAR RIVAL ---

        // 1. Obtener lista de candidatos (Rivales)
        List<dynamic> candidates = [];
        final eventId = widget.eventId ?? gameProvider.currentEventId;

        if (eventId != null) {
          // CRÍTICO (multi-competencia): anclar el ranking a ESTE evento y
          // refrescarlo SIEMPRE antes de atacar. Reutilizar un leaderboard
          // obsoleto de otra competencia deja al caster (evento actual) y al
          // target (evento viejo) en eventos distintos: el RPC aborta con
          // 'target_not_in_event' y el propio jugador aparece como víctima.
          gameProvider.ensureEventContext(eventId);
          await gameProvider.fetchLeaderboard();
        }
        candidates = gameProvider.leaderboard;

        // 2. Filtrar: Excluirme a mí mismo
        //    Comparamos por userId (independiente del evento) además del id de
        //    juego: el gamePlayerId cambia entre competencias y, si el ranking
        //    quedara de otro evento, el filtro por id fallaría y me vería a mí
        //    mismo como objetivo.
        final String? myUserId = playerProvider.currentPlayer?.userId;
        final rivals = candidates.where((p) {
          final String pId = (p is Player) ? p.id : (p['id'] ?? '');
          final String pUserId =
              (p is Player) ? p.userId : (p['user_id']?.toString() ?? '');

          // USAR EL GETTER DEL MODELO: p.isInvisible leerá el status 'invisible' de la vista
          final bool isTargetInvisible =
              (p is Player) ? p.isInvisible : (p['status'] == 'invisible');
          final bool isMe =
              (myUserId != null && pUserId == myUserId) || pId == myPlayerId;

          // Solo se muestran si NO son el usuario actual y NO están invisibles
          return !isMe && !isTargetInvisible;
        }).toList();

        debugPrint(
            'InventoryScreen: Rivals found: ${rivals.length}. Candidates: ${candidates.length}');

        if (rivals.isEmpty) {
          showGameSnackBar(context,
              title: AppLocalizations.of(context)!.noVictimsTitle,
              message: AppLocalizations.of(context)!.noVictimsMessage,
              isError: true);
          return;
        }

        showModalBottomSheet(
          context: context,
          backgroundColor: currentCard,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (modalContext) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    AppLocalizations.of(context)!.selectYourVictim,
                    style: const TextStyle(
                      color: AppTheme.accentGold,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: rivals.length,
                    itemBuilder: (context, index) {
                      final rival = rivals[index];
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration:
                              const BoxDecoration(shape: BoxShape.circle),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Builder(
                              builder: (context) {
                                final avatarId = rival.avatarId;
                                final avatarUrl = rival.avatarUrl;

                                if (avatarId != null && avatarId.isNotEmpty) {
                                  return Image.asset(
                                    'assets/images/avatars/$avatarId.png',
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(
                                        Icons.person,
                                        color: Colors.white70),
                                  );
                                }

                                if (avatarUrl.isNotEmpty &&
                                    avatarUrl.startsWith('http')) {
                                  return Image.network(
                                    avatarUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(
                                        Icons.person,
                                        color: Colors.white70),
                                  );
                                }

                                return const Icon(Icons.person,
                                    color: Colors.white70);
                              },
                            ),
                          ),
                        ),
                        title: Text(rival.name,
                            style: TextStyle(color: currentText)),
                        subtitle: Text('${rival.totalXP} XP',
                            style: TextStyle(color: currentTextSec)),
                        trailing: const Icon(Icons.bolt,
                            color: AppTheme.secondaryPink),
                        onTap: () {
                          final targetGp = rival.gamePlayerId;
                          if (targetGp == null || targetGp.isEmpty) {
                            showGameSnackBar(context,
                                title: AppLocalizations.of(context)!.noGamePlayerIdTitle,
                                message: AppLocalizations.of(context)!.rivalNoGamePlayerId,
                                isError: true);
                            return;
                          }
                          debugPrint(
                              'InventoryScreen: 🟢 TARGET SELECTED via BottomSheet: ${rival.name} ($targetGp)');
                          Navigator.pop(modalContext);
                          _executePower(item, targetGp, rival.name,
                              isOffensive: true,
                              effectProvider: effectProvider,
                              gameProvider: gameProvider);
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        );
      } catch (e) {
        debugPrint("Error cargando rivales: $e");
        showGameSnackBar(context,
            title: AppLocalizations.of(context)!.errorTitle,
            message: '${AppLocalizations.of(context)!.errorTitle} ${AppLocalizations.of(context)!.loadingRivalsError}: $e',
            isError: true);
      }
    } else {
      // --- MODO DEFENSA/BUFF: USAR EN MÍ MISMO ---
      if (myGamePlayerId == null || myGamePlayerId.isEmpty) {
        showGameSnackBar(context,
            title: AppLocalizations.of(context)!.noGamePlayerIdTitle,
            message: AppLocalizations.of(context)!.noGamePlayerIdMessage,
            isError: true);
        return;
      }
      _executePower(item, myGamePlayerId, AppLocalizations.of(context)!.myself,
          isOffensive: false,
          effectProvider: effectProvider,
          gameProvider: gameProvider);
    }
  }

  Future<void> _executePower(
      PowerItem item, String targetGamePlayerId, String targetName,
      {required bool isOffensive,
      required PowerEffectManager effectProvider,
      required GameProvider gameProvider}) async {
    final playerProvider = Provider.of<PlayerProvider>(context, listen: false);

    debugPrint(
        'InventoryScreen: ⚡ _executePower START for ${item.id} on $targetName');

    // Check if mounted before setState
    if (!mounted) {
      debugPrint(
          'InventoryScreen: ⚠️ widget unmounted before _executePower could start');
      return;
    }

    setState(() => _isLoading = true);

    PowerUseResult result = PowerUseResult.error;
    try {
      debugPrint('InventoryScreen: Calling playerProvider.usePower...');
      // Ejecutar lógica en backend
      result = await playerProvider.usePower(
        powerSlug: item.id,
        targetGamePlayerId: targetGamePlayerId,
        effectProvider: effectProvider,
        gameProvider: gameProvider,
      );
    } catch (e) {
      debugPrint('Error executing power: $e');
      result = PowerUseResult.error;
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }

    // CRITICAL: Exit if widget was disposed during async operation
    if (!mounted) return;

    // Map result to a success boolean without changing logic
    final bool success = result == PowerUseResult.success;

    if (success) {
      final suppressed =
          effectProvider.lastDefenseAction == DefenseAction.stealFailed;
      if (suppressed) {
        // No mostramos mensajes ni confirmación de 'ataque enviado' porque
        // el servidor indicó que no había vidas para robar (no se envió efecto).
        return;
      }
      if (isOffensive) {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (_) => const _AttackSuccessDialog(targetName: ''),
        );
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isOffensive
              ? AppLocalizations.of(context)!.attackSentTo(targetName)
              : AppLocalizations.of(context)!.powerActivated(item.name)),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else if (result == PowerUseResult.reflected) {
      // Si fue reflejado, NO mostramos mensaje de éxito ni error.
      // El "Toast" de retorno (ReturnSuccessEffect) ya se encargará de informar al usuario.
      debugPrint("Feedback de ataque suprimido por reflejo (Return).");
    } else if (result == PowerUseResult.blocked) {
      // El feedback visual ("¡ATAQUE BLOQUEADO!") ya es manejado por SabotageOverlay
      // via effectProvider.notifyAttackBlocked(), así que solo evitamos el mensaje de error.
      debugPrint(
          "InventoryScreen: Ataque bloqueado, suprimiendo error genérico.");
    } else if (result == PowerUseResult.gameFinished) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              AppLocalizations.of(context)!.cannotUsePowerFinished),
          backgroundColor: Colors.grey,
        ),
      );
    } else if (result == PowerUseResult.targetFinished) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.targetFinished),
          backgroundColor: Colors.grey,
        ),
      );
    } else {
      final errorMsg = playerProvider.lastPowerError ??
          AppLocalizations.of(context)!.errorUsingItem;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMsg),
          backgroundColor: AppTheme.dangerRed,
        ),
      );
    }
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            size: 80,
            color: AppTheme.accentGold,
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context)!.emptyInventory,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppTheme.accentGold,
              fontWeight: FontWeight.bold,
              shadows: [
                const Shadow(
                  color: Colors.black,
                  offset: Offset(1, 1),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.visitStoreToBuy,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  color: Colors.black,
                  offset: Offset(1, 1),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttackSuccessDialog extends StatefulWidget {
  final PowerItem? item;
  final String targetName;
  const _AttackSuccessDialog({this.item, required this.targetName});

  @override
  State<_AttackSuccessDialog> createState() => _AttackSuccessDialogState();
}

class _AttackSuccessDialogState extends State<_AttackSuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
          tween: Tween(begin: 0.0, end: 1.5)
              .chain(CurveTween(curve: Curves.elasticOut)),
          weight: 40),
      TweenSequenceItem(
          tween: Tween(begin: 1.5, end: 1.2)
              .chain(CurveTween(curve: Curves.easeInOut)),
          weight: 20),
      TweenSequenceItem(
          tween: Tween(begin: 1.2, end: 5.0)
              .chain(CurveTween(curve: Curves.fastOutSlowIn)),
          weight: 40),
    ]).animate(_controller);

    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 20),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 20),
    ]).animate(_controller);

    _controller.forward().then((_) {
      if (mounted) Navigator.pop(context);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(widget.item?.icon ?? '⚡',
                      style: const TextStyle(fontSize: 80)),
                  const SizedBox(height: 10),
                  Material(
                    color: Colors.transparent,
                    child: Text(
                      widget.item == null
                          ? AppLocalizations.of(context)!.attackSent
                          : (widget.item!.id == "extra_life" || widget.item!.id == "shield" 
                              ? AppLocalizations.of(context)!.usedLabel 
                              : AppLocalizations.of(context)!.launchedLabel),
                      style: const TextStyle(
                        color: AppTheme.accentGold,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Material(
                    color: Colors.transparent,
                    child: Text(
                      widget.targetName.isEmpty
                          ? ''
                          : AppLocalizations.of(context)!.targetLabel(widget.targetName),
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
