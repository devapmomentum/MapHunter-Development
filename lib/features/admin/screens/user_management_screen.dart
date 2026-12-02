import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../auth/providers/player_provider.dart';
import '../../../shared/models/player.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/app_localizations.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();
  String _filterStatus = 'all'; // 'all', 'active', 'banned'

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadUsers() async {
    setState(() => _isLoading = true);
    await Provider.of<PlayerProvider>(context, listen: false).fetchAllPlayers();
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final allPlayers = Provider.of<PlayerProvider>(context).allPlayers;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final filteredPlayers = allPlayers.where((player) {
      final searchTerm = _searchController.text.toLowerCase();
      final matchesSearch = player.name.toLowerCase().contains(searchTerm) ||
          player.email.toLowerCase().contains(searchTerm);

      if (player.status == PlayerStatus.pending) return false;

      bool matchesStatus = true;
      if (_filterStatus == 'active') {
        matchesStatus = player.status == PlayerStatus.active;
      } else if (_filterStatus == 'banned') {
        matchesStatus = player.status == PlayerStatus.banned;
      }

      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.people, color: AppTheme.lGoldAction),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.adminUserManagementTitle,
                style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: Theme.of(context).cardTheme.color,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppTheme.lGoldAction),
            onPressed: _loadUsers,
          ),
        ],
      ),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          children: [
            // Sección de Filtros
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                   // Buscador
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: MediaQuery.of(context).size.width > 600
                          ? 300
                          : double.infinity,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                        decoration: InputDecoration(
                          hintText: AppLocalizations.of(context)!.adminSearchUserHint,
                          hintStyle:
                              TextStyle(color: Theme.of(context).textTheme.bodySmall?.color?.withValues(alpha: 0.5)),
                          prefixIcon: const Icon(Icons.search,
                              color: AppTheme.lGoldAction),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 15),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ),
                  // Filtro de Estado
                  Container(
                    width: MediaQuery.of(context).size.width > 600
                        ? 200
                        : double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _filterStatus,
                        dropdownColor: Theme.of(context).cardTheme.color,
                        icon: const Icon(Icons.filter_list,
                            color: AppTheme.lGoldAction),
                        isExpanded: true,
                        style: TextStyle(
                            color: Theme.of(context).textTheme.bodyLarge?.color, 
                            fontWeight: FontWeight.w500),
                        items: [
                          DropdownMenuItem(
                            value: 'all',
                            child: Text(AppLocalizations.of(context)!.adminFilterStatusAll),
                          ),
                          DropdownMenuItem(
                            value: 'active',
                            child: Text(AppLocalizations.of(context)!.adminFilterStatusActive,
                                style: const TextStyle(color: Colors.green)),
                          ),
                          DropdownMenuItem(
                            value: 'banned',
                            child: Text(AppLocalizations.of(context)!.adminFilterStatusBanned,
                                style: const TextStyle(color: Colors.red)),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _filterStatus = value);
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Lista de Usuarios
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filteredPlayers.isEmpty
                      ? Center(
                          child: Text(
                            AppLocalizations.of(context)!.adminNoUsersFound,
                            style:
                                TextStyle(color: Theme.of(context).textTheme.bodySmall?.color, fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          itemCount: filteredPlayers.length,
                          itemBuilder: (context, index) {
                            final player = filteredPlayers[index];
                            return _UserCard(player: player);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final Player player;

  const _UserCard({required this.player});

  @override
  Widget build(BuildContext context) {
    final isBanned = player.status == PlayerStatus.banned;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isBanned ? Colors.red.withValues(alpha: 0.5) : Theme.of(context).dividerColor.withValues(alpha: 0.1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
              backgroundImage: player.avatarUrl.isNotEmpty
                  ? NetworkImage(player.avatarUrl)
                  : null,
              child: player.avatarUrl.isEmpty
                  ? Text(
                      player.name.isNotEmpty
                          ? player.name[0].toUpperCase()
                          : '?',
                      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color))
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player.name.isNotEmpty ? player.name : AppLocalizations.of(context)!.adminUserNoName,
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    player.email,
                    style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
                  ),
                  const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: isBanned
                                ? Colors.red.withValues(alpha: 0.12)
                                : AppTheme.lGoldAction.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: isBanned ? Colors.red.withValues(alpha: 0.5) : AppTheme.lGoldAction.withValues(alpha: 0.5)
                            )
                          ),
                          child: Text(
                            isBanned ? AppLocalizations.of(context)!.adminUserStatusBanned : AppLocalizations.of(context)!.adminUserStatusActive,
                            style: TextStyle(
                              color: isBanned ? Colors.red : AppTheme.lGoldText,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: player.isAdmin 
                                ? Colors.purple.withValues(alpha: 0.12)
                                : player.isStaff
                                    ? Colors.blue.withValues(alpha: 0.12)
                                    : Colors.grey.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: player.isAdmin 
                                  ? Colors.purple.withValues(alpha: 0.5)
                                  : player.isStaff
                                      ? Colors.blue.withValues(alpha: 0.5)
                                      : Colors.grey.withValues(alpha: 0.5)
                            )
                          ),
                          child: Text(
                            player.role.toUpperCase(),
                            style: TextStyle(
                              color: player.isAdmin 
                                  ? Colors.purple 
                                  : player.isStaff
                                      ? Colors.blue
                                      : Colors.grey,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isBanned ? Icons.lock_open : Icons.block,
                color: isBanned ? Colors.green : Colors.orange,
              ),
              tooltip: isBanned ? AppLocalizations.of(context)!.adminTooltipUnban : AppLocalizations.of(context)!.adminTooltipBan,
              onPressed: () => _confirmBanAction(context, player),
            ),
            if (Provider.of<PlayerProvider>(context, listen: false).currentPlayer?.isAdmin == true) ...[
              PopupMenuButton<String>(
                icon: const Icon(Icons.admin_panel_settings, color: Colors.blue),
                tooltip: AppLocalizations.of(context)!.adminTooltipChangeRole,
                onSelected: (newRole) => _confirmChangeRole(context, player, newRole),
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'user', child: Text(AppLocalizations.of(context)!.adminRoleUser)),
                  PopupMenuItem(value: 'user_staff', child: Text(AppLocalizations.of(context)!.adminRoleStaffShort)),
                  PopupMenuItem(value: 'admin', child: Text(AppLocalizations.of(context)!.adminRoleAdminShort)),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.delete_forever, color: Colors.red),
                tooltip: AppLocalizations.of(context)!.adminTooltipDeleteUser,
                onPressed: () => _confirmDeleteAction(context, player),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _confirmDeleteAction(BuildContext context, Player player) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardTheme.color,
        title: Text(AppLocalizations.of(context)!.adminDeleteUserTitle,
            style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        content: Text(
          AppLocalizations.of(context)!.adminDeleteUserConfirm(player.name),
          style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await Provider.of<PlayerProvider>(context, listen: false)
                    .deleteUser(player.id);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(AppLocalizations.of(context)!.adminDeleteUserSuccess)),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: Text(
              AppLocalizations.of(context)!.delete,
              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmBanAction(BuildContext context, Player player) {
    final isBanned = player.status == PlayerStatus.banned;
    final action = isBanned ? 'desbanear' : 'banear';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardTheme.color,
        title: Text(AppLocalizations.of(context)!.adminBanUserTitle,
            style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        content: Text(
          AppLocalizations.of(context)!.adminBanUserConfirm(action, player.name),
          style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await Provider.of<PlayerProvider>(context, listen: false)
                    .toggleBanUser(player.id, !isBanned);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(
                            AppLocalizations.of(context)!.adminBanUserSuccess(isBanned ? AppLocalizations.of(context)!.adminBanUserStatusUnbanned : AppLocalizations.of(context)!.adminBanUserStatusBanned))),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: Text(
              isBanned ? AppLocalizations.of(context)!.adminBanUserActionUnban : AppLocalizations.of(context)!.adminBanUserActionBan,
              style: TextStyle(color: isBanned ? Colors.green : Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  String _panelRoleName(String role) => role == 'user_staff' ? 'staff' : role;

  void _confirmChangeRole(BuildContext context, Player player, String newRole) {
    if (player.role == newRole) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Theme.of(context).cardTheme.color,
        title: Text(AppLocalizations.of(context)!.adminChangeRoleTitle,
            style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        content: Text(
          AppLocalizations.of(context)!.adminChangeRoleConfirm(player.name, _panelRoleName(newRole)),
          style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await Provider.of<PlayerProvider>(context, listen: false)
                    .updateUserRole(player.userId, newRole);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(AppLocalizations.of(context)!.adminChangeRoleSuccess(_panelRoleName(newRole)))),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              }
            },
            child: Text(AppLocalizations.of(context)!.confirm),
          ),
        ],
      ),
    );
  }
}
