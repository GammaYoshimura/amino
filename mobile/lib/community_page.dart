import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'auth_api.dart';
import 'async_state.dart';
import 'theme.dart';

dynamic value(Map<String, dynamic> item, String key) =>
    item[key] ?? item[key[0].toUpperCase() + key.substring(1)];

void _noop() {}

class AminoAvatar extends StatelessWidget {
  const AminoAvatar({
    super.key,
    required this.label,
    this.radius = 20,
    this.color,
  });
  final String label;
  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    const palette = [
      Color(0xff7146de),
      Color(0xffe45d88),
      Color(0xff168c83),
      Color(0xffdf8b32),
      Color(0xff3983cf),
      Color(0xff9a5caf),
    ];
    final trimmed = label.trim();
    final stableHash = trimmed.codeUnits.fold<int>(
      17,
      (hash, unit) => hash * 31 + unit,
    );
    final background = color ?? palette[stableHash.abs() % palette.length];
    final initial = trimmed.isEmpty
        ? 'A'
        : trimmed.characters.first.toUpperCase();
    return CircleAvatar(
      radius: radius,
      backgroundColor: background,
      child: Text(
        initial,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: radius * .9,
        ),
      ),
    );
  }
}

Route<void> aminoRoute(String name, Widget page) => MaterialPageRoute<void>(
  settings: RouteSettings(name: name),
  maintainState: true,
  builder: (_) => page,
);

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.identity,
    required this.logout,
    required this.api,
  });
  final Map<String, dynamic> identity;
  final VoidCallback logout;
  final AuthApi api;
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> communities = [];
  Map<String, dynamic>? daily;
  bool loading = true;
  bool dailyLoading = true;
  bool claiming = false;
  String? error;
  String? pendingCommunityLeave;
  String? dailyError;
  late String displayName;
  int selectedTab = 0;
  @override
  void initState() {
    super.initState();
    displayName = widget.identity['DisplayName'] as String? ?? 'Miembro';
    refresh();
    refreshDaily();
  }

  Future<void> editProfile() async {
    final controller = TextEditingController(text: displayName);
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar perfil'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 32,
          decoration: const InputDecoration(labelText: 'Nombre público'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
    if (approved != true) {
      controller.dispose();
      return;
    }
    try {
      final result = await widget.api.updateDisplayName(controller.text);
      if (mounted)
        setState(
          () => displayName = result['display_name'] as String? ?? displayName,
        );
    } on AuthException catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      controller.dispose();
    }
  }

  Future<void> refreshDaily() async {
    try {
      final result = await widget.api.dailyStatus();
      if (mounted)
        setState(() {
          daily = result;
          dailyLoading = false;
          dailyError = null;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          dailyLoading = false;
          dailyError = e.message;
        });
    }
  }

  Future<void> claimDaily() async {
    setState(() {
      claiming = true;
      dailyError = null;
    });
    try {
      final result = await widget.api.claimDailyVisit();
      if (mounted)
        setState(() {
          daily = result;
          claiming = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          dailyError = e.message;
          claiming = false;
        });
    }
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.communities();
      if (mounted)
        setState(() {
          communities = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> leaveCommunity(Map<String, dynamic> item) async {
    final id = value(item, 'id')?.toString();
    if (id == null) return;
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Salir de la comunidad'),
        content: Text(
          '¿Quieres salir de ${value(item, 'name') ?? 'esta comunidad'}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salir'),
          ),
        ],
      ),
    );
    if (approved != true) return;
    pendingCommunityLeave = id;
    try {
      await widget.api.leaveCommunity(id);
      pendingCommunityLeave = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> retryCommunityLeave() async {
    final id = pendingCommunityLeave;
    if (id == null) {
      await refresh();
      return;
    }
    try {
      await widget.api.leaveCommunity(id);
      pendingCommunityLeave = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> create() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: '/communities/create'),
        builder: (_) => CommunityCreatePage(api: widget.api),
      ),
    );
    if (created == true && mounted) await refresh();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    drawer: Drawer(
      width: 320,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 18),
                    child: Row(
                      children: [
                        AminoAvatar(label: displayName, radius: 25),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              Text(
                                'Tu perfil en Amino',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Editar perfil',
                          onPressed: () {
                            Navigator.pop(context);
                            editProfile();
                          },
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      ],
                    ),
                  ),
                  _drawerSection(context, 'AMINO'),
                  const SizedBox(height: 6),
                  _drawerItem(
                    context,
                    icon: Icons.people_alt_rounded,
                    label: 'Mis comunidades',
                    index: 0,
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.explore_rounded,
                    label: 'Explorar',
                    index: 1,
                  ),
                  _drawerItem(
                    context,
                    icon: Icons.dynamic_feed_rounded,
                    label: 'Actividad reciente',
                    index: 2,
                  ),
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    leading: const Icon(Icons.forum_rounded),
                    title: const Text('Mis salas'),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.of(context).push(
                        aminoRoute(
                          '/chats/joined',
                          JoinedChatsPage(api: widget.api),
                        ),
                      );
                    },
                  ),
                  if (communities.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    _drawerSection(context, 'TUS COMUNIDADES'),
                    const SizedBox(height: 6),
                    for (final item in communities)
                      if (item is Map<String, dynamic>)
                        ListTile(
                          dense: true,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          leading: AminoAvatar(
                            label:
                                value(item, 'name') as String? ?? 'Comunidad',
                            radius: 17,
                            color: communityColorFor(item),
                          ),
                          title: Text(
                            value(item, 'name') as String? ?? 'Comunidad',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              aminoRoute(
                                '/communities/feed',
                                FeedPage(
                                  api: widget.api,
                                  community: item,
                                  currentAccountId:
                                      widget.identity['ID'] as String?,
                                ),
                              ),
                            );
                          },
                        ),
                  ],
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              dense: true,
              leading: const Icon(Icons.devices_outlined),
              title: const Text('Dispositivos conectados'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(
                  context,
                ).push(aminoRoute('/sessions', SessionsPage(api: widget.api)));
              },
            ),
            ListTile(
              dense: true,
              leading: Icon(
                Icons.logout_rounded,
                color: Theme.of(context).colorScheme.error,
              ),
              title: Text(
                'Cerrar sesión',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              onTap: () {
                Navigator.pop(context);
                widget.logout();
              },
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    ),
    appBar: AppBar(
      title: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff7546eb), Color(0xffff6b75)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.bubble_chart_rounded,
              color: Colors.white,
              size: 23,
            ),
          ),
          const SizedBox(width: 10),
          Text(switch (selectedTab) {
            0 => 'Comunidades',
            1 => 'Explorar',
            _ => 'Actividad',
          }),
        ],
      ),
    ),
    floatingActionButton: selectedTab == 0
        ? FloatingActionButton.extended(
            onPressed: create,
            icon: const Icon(Icons.add),
            label: const Text('Crear comunidad'),
          )
        : null,
    body: IndexedStack(
      index: selectedTab,
      children: [
        RefreshIndicator(
          onRefresh: refresh,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              Spacing.medium,
              Spacing.medium,
              Spacing.medium,
              100,
            ),
            children: [
              const SizedBox(height: 8),
              Text(
                'TU RINCÓN EN AMINO',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: const Color(0xff7954cc),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Hola, $displayName 👋',
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(fontSize: 27),
              ),
              const SizedBox(height: 5),
              Text(
                'Tu gente y tus pasiones, todo en un mismo lugar.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xff6139d4), Color(0xff9164f2)],
                    ),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .18),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(
                              Icons.local_fire_department_rounded,
                              color: Color(0xffffd477),
                              size: 25,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tu racha Amino',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                                Text(
                                  'Un pequeño hola cada día suma',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Colors.white.withValues(
                                          alpha: .82,
                                        ),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (dailyLoading) ...[
                        const SizedBox(height: 14),
                        const LinearProgressIndicator(
                          color: Colors.white,
                          backgroundColor: Color(0x447fffff),
                        ),
                      ],
                      if (dailyError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          dailyError!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                      if (daily != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          '${value(daily!, 'streak') ?? 0} días seguidos',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                        if ((value(daily!, 'achievements') as List<dynamic>? ??
                                [])
                            .contains('seven_day_checkin'))
                          const Chip(
                            avatar: Icon(Icons.emoji_events_outlined),
                            label: Text('Logro: 7 días seguidos'),
                          ),
                        const SizedBox(height: 10),
                        FilledButton.tonalIcon(
                          onPressed:
                              claiming || value(daily!, 'checked_in') == true
                              ? null
                              : claimDaily,
                          icon: Icon(
                            value(daily!, 'checked_in') == true
                                ? Icons.check
                                : Icons.today,
                          ),
                          label: Text(
                            claiming
                                ? 'Guardando…'
                                : value(daily!, 'checked_in') == true
                                ? 'Ya pasaste por aquí hoy'
                                : 'Pasar a saludar',
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xff5631bf),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Spacing.medium),
              AsyncStateBanner(
                loading: loading,
                error: error,
                empty: communities.isEmpty,
                emptyMessage:
                    'Todavía no tienes comunidades. Crea una para empezar.',
                onRetry: retryCommunityLeave,
              ),
              if (!loading && communities.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  'TUS COMUNIDADES',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
              ],
              for (final item in communities)
                if (item is Map<String, dynamic>)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () => Navigator.push(
                          context,
                          aminoRoute(
                            '/communities/feed',
                            FeedPage(
                              api: widget.api,
                              community: item,
                              currentAccountId:
                                  widget.identity['ID'] as String?,
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              AminoAvatar(
                                label:
                                    value(item, 'name') as String? ??
                                    'Comunidad',
                                radius: 27,
                                color: communityColorFor(item),
                              ),
                              const SizedBox(width: 13),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      value(item, 'name') as String? ??
                                          'Comunidad',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'amino/${value(item, 'slug') as String? ?? ''}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    if (((value(item, 'description')
                                                as String?) ??
                                            '')
                                        .isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        value(item, 'description') as String,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                onSelected: (action) {
                                  if (action == 'leave') leaveCommunity(item);
                                },
                                itemBuilder: (_) => const [
                                  PopupMenuItem(
                                    value: 'leave',
                                    child: Text('Salir de la comunidad'),
                                  ),
                                ],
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
        DiscoverPage(api: widget.api, embedded: true),
        RecentPage(
          api: widget.api,
          isSelected: selectedTab == 2,
          currentAccountId: widget.identity['ID'] as String?,
        ),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: selectedTab,
      onDestinationSelected: (index) {
        setState(() => selectedTab = index);
        if (index == 0) refresh();
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.people_outline),
          label: 'Comunidades',
        ),
        NavigationDestination(
          icon: Icon(Icons.explore_outlined),
          label: 'Explorar',
        ),
        NavigationDestination(
          icon: Icon(Icons.dynamic_feed_outlined),
          selectedIcon: Icon(Icons.dynamic_feed_rounded),
          label: 'Actividad',
        ),
      ],
    ),
  );

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final selected = selectedTab == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: ListTile(
        selected: selected,
        selectedTileColor: Theme.of(context).colorScheme.primaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        leading: Icon(
          icon,
          color: selected ? Theme.of(context).colorScheme.primary : null,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          setState(() => selectedTab = index);
          if (index == 0) refresh();
        },
      ),
    );
  }

  Widget _drawerSection(BuildContext context, String label) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          letterSpacing: 1.2,
          fontWeight: FontWeight.w800,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}

class CommunityCreatePage extends StatefulWidget {
  const CommunityCreatePage({super.key, required this.api});
  final AuthApi api;

  @override
  State<CommunityCreatePage> createState() => _CommunityCreatePageState();
}

class _CommunityCreatePageState extends State<CommunityCreatePage> {
  final name = TextEditingController();
  final slug = TextEditingController();
  String visibility = 'public';
  String? requestKey;
  String? error;
  bool saving = false;

  @override
  void dispose() {
    name.dispose();
    slug.dispose();
    super.dispose();
  }

  Future<void> create() async {
    if (saving) return;
    if (name.text.trim().isEmpty || slug.text.trim().isEmpty) {
      setState(() => error = 'Añade un nombre y una dirección para continuar.');
      return;
    }
    setState(() {
      saving = true;
      error = null;
    });
    try {
      requestKey ??= widget.api.newIdempotencyKey();
      await widget.api.createCommunity(
        name.text.trim(),
        slug.text.trim(),
        visibility: visibility,
        idempotencyKey: requestKey,
      );
      if (mounted) Navigator.pop(context, true);
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Crear comunidad')),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
              children: [
                Text(
                  'Dale un espacio a tu gente',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'Elige un nombre y una dirección que sea fácil de recordar. Después podrás invitar a otras personas.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: name,
                  enabled: !saving,
                  maxLength: 60,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) {
                    requestKey = null;
                    if (error != null) setState(() => error = null);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Nombre de la comunidad',
                    hintText: 'Por ejemplo: Club de lectura',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: slug,
                  enabled: !saving,
                  maxLength: 48,
                  autocorrect: false,
                  onChanged: (_) {
                    requestKey = null;
                    if (error != null) setState(() => error = null);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Dirección',
                    prefixText: 'amino/ ',
                    hintText: 'club-de-lectura',
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Quién puede entrar',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'public',
                      label: Text('Pública'),
                      icon: Icon(Icons.public_rounded),
                    ),
                    ButtonSegment(
                      value: 'private',
                      label: Text('Privada'),
                      icon: Icon(Icons.lock_outline_rounded),
                    ),
                  ],
                  selected: {visibility},
                  onSelectionChanged: saving
                      ? null
                      : (selected) => setState(() {
                          visibility = selected.first;
                          requestKey = null;
                        }),
                ),
                const SizedBox(height: 7),
                Text(
                  visibility == 'public'
                      ? 'Cualquiera podrá encontrarla en Explorar.'
                      : 'Solo podrán entrar las personas que invites.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: 16),
                  AsyncStateBanner(
                    loading: false,
                    error: error,
                    empty: false,
                    emptyMessage: '',
                    onRetry: create,
                  ),
                ],
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                top: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.outlineVariant.withValues(alpha: .5),
                ),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: SafeArea(
              top: false,
              child: FilledButton(
                onPressed: saving ? null : create,
                child: saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Crear comunidad'),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class RecentPage extends StatefulWidget {
  const RecentPage({
    super.key,
    required this.api,
    required this.isSelected,
    this.currentAccountId,
  });
  final AuthApi api;
  final bool isSelected;
  final String? currentAccountId;

  @override
  State<RecentPage> createState() => _RecentPageState();
}

class _RecentPageState extends State<RecentPage> {
  List<dynamic> posts = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  @override
  void didUpdateWidget(covariant RecentPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.recentPosts();
      if (mounted) {
        setState(() {
          posts = result;
          loading = false;
        });
      }
    } on AuthException catch (e) {
      if (mounted) {
        setState(() {
          error = e.message;
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: refresh,
    child: ListView(
      padding: const EdgeInsets.all(Spacing.medium),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TU COMUNIDAD EN MOVIMIENTO',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: const Color(0xff7954cc),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Lo último de tu gente',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        AsyncStateBanner(
          loading: loading,
          error: error,
          empty: posts.isEmpty,
          emptyMessage: 'Todavía no hay publicaciones en tus comunidades.',
          onRetry: refresh,
        ),
        for (final item in posts)
          if (item is Map<String, dynamic>)
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => Navigator.push(
                  context,
                  aminoRoute(
                    '/communities/feed',
                    FeedPage(
                      api: widget.api,
                      currentAccountId: widget.currentAccountId,
                      community: {
                        'id': value(item, 'community_id'),
                        'name': value(item, 'community_name'),
                      },
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AminoAvatar(
                            label:
                                value(item, 'community_name') as String? ??
                                'Comunidad',
                            radius: 17,
                            color: communityColorFor(item),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${value(item, 'community_name') ?? 'Comunidad'} · ${value(item, 'author') ?? 'Miembro'}',
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        value(item, 'title') as String? ?? '',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        value(item, 'body') as String? ?? '',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    ),
  );
}

class FeedPage extends StatefulWidget {
  const FeedPage({
    super.key,
    required this.api,
    required this.community,
    this.currentAccountId,
  });
  final AuthApi api;
  final Map<String, dynamic> community;
  final String? currentAccountId;
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  List<dynamic> posts = [];
  bool loading = true;
  String? error;
  String categoryFilter = '';
  int feedRevision = 0;
  String? pendingCategoryPost;
  String? pendingCategory;
  String? pendingLikePost;
  bool pendingLikeWasLiked = false;
  String get communityId => value(widget.community, 'id') as String;

  Color get communityColor {
    final raw = value(widget.community, 'accent_color') as String? ?? '#6750A4';
    final hex = raw.replaceFirst('#', '');
    return Color(int.tryParse('FF$hex', radix: 16) ?? 0xFF6750A4);
  }

  Future<void> editCommunity() async {
    final description = TextEditingController(
      text: value(widget.community, 'description') as String? ?? '',
    );
    final rules = TextEditingController(
      text: value(widget.community, 'rules') as String? ?? '',
    );
    final colors = {
      '#6750A4': 'Violeta',
      '#D94383': 'Rosa',
      '#1565C0': 'Azul',
      '#00897B': 'Turquesa',
      '#C62828': 'Rojo',
      '#EF6C00': 'Naranja',
      '#7048E8': 'Lavanda',
      '#279B61': 'Verde',
      '#F4B400': 'Dorado',
      '#334EAC': 'Índigo',
      '#00A6A6': 'Aguamarina',
      '#E56B6F': 'Coral',
    };
    final storedColor =
        value(widget.community, 'accent_color') as String? ?? '#6750A4';
    var color = colors.containsKey(storedColor)
        ? storedColor
        : colors.keys.first;
    var saving = false;
    String? dialogError;
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Personalizar comunidad'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: description,
                  enabled: !saving,
                  maxLength: 500,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Descripción'),
                ),
                TextField(
                  controller: rules,
                  enabled: !saving,
                  maxLength: 2000,
                  minLines: 3,
                  maxLines: 5,
                  decoration: const InputDecoration(labelText: 'Reglas'),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(int.parse('FF${color.substring(1)}', radix: 16)),
                        Color.lerp(
                          Color(
                            int.parse('FF${color.substring(1)}', radix: 16),
                          ),
                          const Color(0xff211536),
                          .25,
                        )!,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      AminoAvatar(
                        label:
                            value(widget.community, 'name') as String? ??
                            'Comunidad',
                        radius: 21,
                        color: Colors.white.withValues(alpha: .2),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'VISTA PREVIA',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: .78),
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.1,
                              ),
                            ),
                            Text(
                              value(widget.community, 'name') as String? ??
                                  'Comunidad',
                              style: Theme.of(dialogContext)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Color de tu comunidad',
                    style: Theme.of(dialogContext).textTheme.labelLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final entry in colors.entries)
                      Semantics(
                        label: entry.value,
                        button: true,
                        selected: color == entry.key,
                        child: Tooltip(
                          message: entry.value,
                          child: InkWell(
                            onTap: saving
                                ? null
                                : () => updateDialog(() => color = entry.key),
                            customBorder: const CircleBorder(),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Color(
                                  int.parse(
                                    'FF${entry.key.substring(1)}',
                                    radix: 16,
                                  ),
                                ),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: color == entry.key
                                      ? Theme.of(
                                          dialogContext,
                                        ).colorScheme.onSurface
                                      : Colors.transparent,
                                  width: 3,
                                ),
                              ),
                              child: color == entry.key
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (dialogError != null)
                  Text(
                    dialogError!,
                    style: TextStyle(
                      color: Theme.of(dialogContext).colorScheme.error,
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        await widget.api.updateCommunitySettings(
                          communityId,
                          description: description.text,
                          rules: rules.text,
                          accentColor: color,
                        );
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } on AuthException catch (e) {
                        if (dialogContext.mounted)
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                      }
                    },
              child: Text(saving ? 'Guardando…' : 'Guardar'),
            ),
          ],
        ),
      ),
    );
    description.dispose();
    rules.dispose();
    if (saved == true && mounted)
      setState(() {
        widget.community['description'] = description.text;
        widget.community['rules'] = rules.text;
        widget.community['accent_color'] = color;
      });
  }

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    final revision = ++feedRevision;
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.feed(
        communityId,
        category: categoryFilter,
      );
      if (mounted && revision == feedRevision)
        setState(() {
          posts = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted && revision == feedRevision)
        setState(() {
          error = e.message;
          loading = false;
        });
    } on Object {
      if (mounted && revision == feedRevision)
        setState(() {
          error = 'No se pudo cargar el feed. Inténtalo otra vez.';
          loading = false;
        });
    }
  }

  void selectFeedCategory(String category) {
    if (category == categoryFilter) return;
    setState(() => categoryFilter = category);
    refresh();
  }

  Future<void> retryPendingCategory() async {
    final likePostId = pendingLikePost;
    if (likePostId != null) {
      try {
        if (pendingLikeWasLiked) {
          await widget.api.unlikePost(likePostId);
        } else {
          await widget.api.likePost(likePostId);
        }
        pendingLikePost = null;
        await refresh();
      } on AuthException catch (e) {
        if (mounted) setState(() => error = e.message);
      }
      return;
    }
    final post = pendingCategoryPost;
    final category = pendingCategory;
    if (post == null || category == null) {
      await refresh();
      return;
    }
    try {
      await widget.api.classifyPost(post, category);
      pendingCategoryPost = null;
      pendingCategory = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> publish() async {
    final published = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        settings: const RouteSettings(name: '/posts/create'),
        builder: (_) =>
            PostComposerPage(api: widget.api, community: widget.community),
      ),
    );
    if (published == true && mounted) await refresh();
  }

  Future<void> editPost(Map<String, dynamic> post) async {
    final title = TextEditingController(
      text: value(post, 'title') as String? ?? '',
    );
    final body = TextEditingController(
      text: value(post, 'body') as String? ?? '',
    );
    final postId = value(post, 'id') as String;
    final version = value(post, 'version') as int? ?? 1;
    var saving = false;
    String? dialogError;
    String? idempotencyKey;
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Editar publicación'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                enabled: !saving,
                maxLength: 120,
                onChanged: (_) => idempotencyKey = null,
                decoration: const InputDecoration(labelText: 'Título'),
              ),
              TextField(
                controller: body,
                enabled: !saving,
                minLines: 3,
                maxLines: 6,
                maxLength: 12000,
                onChanged: (_) => idempotencyKey = null,
                decoration: const InputDecoration(labelText: 'Texto'),
              ),
              if (dialogError != null)
                Text(
                  dialogError!,
                  style: TextStyle(
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      if (title.text.trim().isEmpty ||
                          body.text.trim().isEmpty) {
                        updateDialog(
                          () => dialogError =
                              'El título y el texto son obligatorios.',
                        );
                        return;
                      }
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        idempotencyKey ??= widget.api.newIdempotencyKey();
                        await widget.api.editPost(
                          postId,
                          title.text,
                          body.text,
                          version,
                          idempotencyKey: idempotencyKey!,
                        );
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } on AuthException catch (e) {
                        if (dialogContext.mounted)
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                      }
                    },
              child: Text(
                saving
                    ? 'Guardando…'
                    : dialogError == null
                    ? 'Guardar'
                    : 'Reintentar',
              ),
            ),
          ],
        ),
      ),
    );
    title.dispose();
    body.dispose();
    if (saved == true) await refresh();
  }

  Future<void> classifyPost(Map<String, dynamic> post) async {
    final id = value(post, 'id')?.toString();
    if (id == null) return;
    const categories = {
      'general': 'General',
      'pregunta': 'Pregunta',
      'anuncio': 'Anuncio',
      'guia': 'Guía',
    };
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final entry in categories.entries)
              ListTile(
                title: Text(entry.value),
                onTap: () => Navigator.pop(context, entry.key),
              ),
          ],
        ),
      ),
    );
    if (choice == null) return;
    pendingCategoryPost = id;
    pendingCategory = choice;
    try {
      await widget.api.classifyPost(id, choice);
      pendingCategoryPost = null;
      pendingCategory = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> likePost(Map<String, dynamic> post) async {
    final id = value(post, 'id')?.toString();
    if (id == null) return;
    pendingLikePost = id;
    pendingLikeWasLiked = value(post, 'liked_by_me') == true;
    try {
      if (value(post, 'liked_by_me') == true) {
        await widget.api.unlikePost(id);
      } else {
        await widget.api.likePost(id);
      }
      pendingLikePost = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> deleteOwnPost(Map<String, dynamic> post) async {
    final postId = value(post, 'id') as String;
    var saving = false;
    var attempted = false;
    String? dialogError;
    String? idempotencyKey;
    final deleted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Eliminar publicación'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('La publicación dejará de aparecer en la comunidad.'),
              if (dialogError != null) ...[
                const SizedBox(height: Spacing.small),
                Text(
                  dialogError!,
                  style: TextStyle(
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        attempted = true;
                        idempotencyKey ??= widget.api.newIdempotencyKey();
                        await widget.api.deletePost(
                          postId,
                          idempotencyKey: idempotencyKey!,
                        );
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } on AuthException catch (e) {
                        if (dialogContext.mounted)
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                      }
                    },
              child: Text(
                saving
                    ? 'Eliminando…'
                    : dialogError == null
                    ? 'Eliminar'
                    : 'Reintentar',
              ),
            ),
          ],
        ),
      ),
    );
    if (deleted == true || attempted) await refresh();
  }

  void selectPostAction(String action, Map<String, dynamic> post) {
    switch (action) {
      case 'edit':
        editPost(post);
        break;
      case 'delete':
        deleteOwnPost(post);
        break;
      case 'category':
        classifyPost(post);
        break;
    }
  }

  Future<void> setAlias() async {
    final controller = TextEditingController();
    var saving = false;
    String? dialogError;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Tu alias en esta comunidad'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                enabled: !saving,
                maxLength: 32,
                decoration: const InputDecoration(labelText: 'Alias'),
              ),
              if (dialogError != null)
                Text(
                  dialogError!,
                  style: TextStyle(
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      if (controller.text.trim().isEmpty) {
                        updateDialog(
                          () => dialogError =
                              'Escribe un alias de 1 a 32 caracteres.',
                        );
                        return;
                      }
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        await widget.api.setCommunityAlias(
                          communityId,
                          controller.text,
                        );
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } on AuthException catch (e) {
                        if (dialogContext.mounted)
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                      }
                    },
              child: Text(
                saving
                    ? 'Guardando…'
                    : dialogError == null
                    ? 'Guardar'
                    : 'Reintentar',
              ),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alias guardado para esta comunidad.')),
      );
    }
  }

  Future<void> setBio() async {
    final bio = TextEditingController();
    final language = TextEditingController(text: 'es');
    var saving = false;
    String? dialogError;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Tu biografía en esta comunidad'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: bio,
                enabled: !saving,
                maxLength: 500,
                minLines: 3,
                maxLines: 5,
                decoration: const InputDecoration(labelText: 'Biografía'),
              ),
              TextField(
                controller: language,
                enabled: !saving,
                maxLength: 35,
                decoration: const InputDecoration(
                  labelText: 'Idioma (por ejemplo, es o es-MX)',
                ),
              ),
              if (dialogError != null)
                Text(
                  dialogError!,
                  style: TextStyle(
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        await widget.api.setCommunityBio(
                          communityId,
                          bio.text,
                          language.text,
                        );
                        if (dialogContext.mounted)
                          Navigator.pop(dialogContext, true);
                      } on AuthException catch (e) {
                        if (dialogContext.mounted)
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                      }
                    },
              child: Text(
                saving
                    ? 'Guardando…'
                    : dialogError == null
                    ? 'Guardar'
                    : 'Reintentar',
              ),
            ),
          ],
        ),
      ),
    );
    bio.dispose();
    language.dispose();
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Biografía guardada para la comunidad.')),
      );
    }
  }

  Future<void> showComments(Map<String, dynamic> post) async {
    await Navigator.push(
      context,
      aminoRoute(
        '/posts/comments',
        CommentsPage(
          api: widget.api,
          post: post,
          currentAccountId: widget.currentAccountId,
        ),
      ),
    );
  }

  Future<void> showProfile(String accountId) async {
    await Navigator.push(
      context,
      aminoRoute(
        '/communities/profile',
        CommunityProfilePage(
          api: widget.api,
          communityId: communityId,
          accountId: accountId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(value(widget.community, 'name') as String? ?? 'Comunidad'),
      backgroundColor: communityColor,
      foregroundColor: Colors.white,
      actions: [
        if (value(widget.community, 'role') == 'leader')
          IconButton(
            tooltip: 'Personalizar comunidad',
            icon: const Icon(Icons.palette_outlined),
            onPressed: editCommunity,
          ),
        if (value(widget.community, 'role') == 'leader')
          IconButton(
            tooltip: 'Historial de moderación',
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              aminoRoute(
                '/communities/moderation',
                CommunityModerationPage(
                  api: widget.api,
                  communityId: communityId,
                ),
              ),
            ),
          ),
        if (value(widget.community, 'role') == 'leader')
          IconButton(
            tooltip: 'Invitaciones',
            icon: const Icon(Icons.link_outlined),
            onPressed: () => Navigator.push(
              context,
              aminoRoute(
                '/communities/invites',
                CommunityInvitesPage(api: widget.api, communityId: communityId),
              ),
            ),
          ),
        IconButton(
          tooltip: 'Miembros',
          icon: const Icon(Icons.people_outline),
          onPressed: () => Navigator.push(
            context,
            aminoRoute(
              '/communities/members',
              CommunityMembersPage(api: widget.api, communityId: communityId),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Enviar feedback de beta',
          icon: const Icon(Icons.feedback_outlined),
          onPressed: () => Navigator.push(
            context,
            aminoRoute(
              '/communities/feedback',
              CommunityFeedbackPage(
                api: widget.api,
                communityId: communityId,
                canReview: value(widget.community, 'role') == 'leader',
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Cambiar alias en esta comunidad',
          icon: const Icon(Icons.badge_outlined),
          onPressed: setAlias,
        ),
        IconButton(
          tooltip: 'Editar biografía en esta comunidad',
          icon: const Icon(Icons.edit_note),
          onPressed: setBio,
        ),
        IconButton(
          tooltip: 'Salas de chat',
          icon: const Icon(Icons.forum_outlined),
          onPressed: () => Navigator.push(
            context,
            aminoRoute(
              '/communities/chats',
              ChatsPage(api: widget.api, community: widget.community),
            ),
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: publish,
      icon: const Icon(Icons.edit),
      label: const Text('Publicar'),
    ),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          Spacing.medium,
          Spacing.medium,
          Spacing.medium,
          100,
        ),
        children: [
          Wrap(
            spacing: Spacing.small,
            runSpacing: 4,
            children: [
              for (final item in const {
                '': 'Todas',
                'general': 'General',
                'pregunta': 'Preguntas',
                'anuncio': 'Anuncios',
                'guia': 'Guías',
              }.entries)
                ChoiceChip(
                  label: Text(item.value),
                  selected: categoryFilter == item.key,
                  onSelected: loading
                      ? null
                      : (_) => selectFeedCategory(item.key),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  communityColor,
                  Color.lerp(communityColor, const Color(0xff211536), .2)!,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .18),
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: Colors.white,
                        size: 27,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            value(widget.community, 'name') as String? ??
                                'Comunidad',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                          ),
                          Text(
                            'amino/${value(widget.community, 'slug') as String? ?? ''}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Colors.white.withValues(alpha: .84),
                                ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.groups_rounded,
                      color: Colors.white.withValues(alpha: .9),
                    ),
                  ],
                ),
                if (((value(widget.community, 'description') as String?) ?? '')
                    .trim()
                    .isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    value(widget.community, 'description') as String,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      height: 1.35,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(
                      Icons.forum_rounded,
                      color: Colors.white.withValues(alpha: .9),
                      size: 17,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Un lugar para compartir lo que te gusta',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Conversaciones',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              Text(
                '${posts.length} ${posts.length == 1 ? 'publicación' : 'publicaciones'}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AsyncStateBanner(
            loading: loading,
            error: error,
            empty: posts.isEmpty,
            emptyMessage: 'El feed está vacío. Sé el primero en publicar.',
            onRetry: retryPendingCategory,
          ),
          if (((value(widget.community, 'description') as String?) ?? '')
                  .isNotEmpty ||
              ((value(widget.community, 'rules') as String?) ?? '').isNotEmpty)
            Card(
              color: communityColor.withValues(alpha: 0.10),
              child: Padding(
                padding: const EdgeInsets.all(Spacing.medium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (((value(widget.community, 'description') as String?) ??
                            '')
                        .isNotEmpty)
                      Text(value(widget.community, 'description') as String),
                    if (((value(widget.community, 'rules') as String?) ?? '')
                        .isNotEmpty) ...[
                      const SizedBox(height: Spacing.small),
                      Text(
                        'Reglas',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(value(widget.community, 'rules') as String),
                    ],
                  ],
                ),
              ),
            ),
          for (final post in posts)
            if (post is Map<String, dynamic>)
              Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(17, 15, 13, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AminoAvatar(
                            label:
                                value(post, 'author') as String? ?? 'Miembro',
                            radius: 19,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  value(post, 'author') as String? ?? 'Miembro',
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(fontWeight: FontWeight.w800),
                                ),
                                Text(
                                  'en ${value(widget.community, 'name') as String? ?? 'la comunidad'}',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          if ((value(post, 'category') as String? ??
                                  'general') !=
                              'general')
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: communityColor.withValues(alpha: .12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                communityPostCategoryLabel(
                                  value(post, 'category') as String? ??
                                      'general',
                                ),
                                style: TextStyle(
                                  color: communityColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        value(post, 'title') as String? ?? '',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        value(post, 'body') as String? ?? '',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(height: 1.42),
                      ),
                      const SizedBox(height: 10),
                      Divider(
                        color: Theme.of(
                          context,
                        ).colorScheme.outlineVariant.withValues(alpha: .45),
                        height: 1,
                      ),
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () => showComments(post),
                            icon: const Icon(Icons.chat_bubble_outline),
                            label: const Text('Comentar'),
                          ),
                          TextButton.icon(
                            onPressed: pendingLikePost == value(post, 'id')
                                ? null
                                : () => likePost(post),
                            icon: Icon(
                              value(post, 'liked_by_me') == true
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                            label: Text('${value(post, 'likes_count') ?? 0}'),
                          ),
                          const Spacer(),
                          if (value(widget.community, 'role') == 'leader' ||
                              (widget.currentAccountId != null &&
                                  value(post, 'author_id') ==
                                      widget.currentAccountId))
                            PopupMenuButton<String>(
                              tooltip: 'Acciones de publicación',
                              onSelected: (action) =>
                                  selectPostAction(action, post),
                              itemBuilder: (context) => [
                                if (widget.currentAccountId != null &&
                                    value(post, 'author_id') ==
                                        widget.currentAccountId)
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: ListTile(
                                      dense: true,
                                      leading: Icon(Icons.edit_outlined),
                                      title: Text('Editar'),
                                    ),
                                  ),
                                if (value(widget.community, 'role') ==
                                        'leader' ||
                                    (widget.currentAccountId != null &&
                                        value(post, 'author_id') ==
                                            widget.currentAccountId))
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: ListTile(
                                      dense: true,
                                      leading: Icon(Icons.delete_outline),
                                      title: Text('Eliminar publicación'),
                                    ),
                                  ),
                                if (value(widget.community, 'role') ==
                                        'leader' ||
                                    (widget.currentAccountId != null &&
                                        value(post, 'author_id') ==
                                            widget.currentAccountId))
                                  const PopupMenuItem(
                                    value: 'category',
                                    child: ListTile(
                                      dense: true,
                                      leading: Icon(Icons.label_outline),
                                      title: Text('Cambiar categoría'),
                                    ),
                                  ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class PostComposerPage extends StatefulWidget {
  const PostComposerPage({
    super.key,
    required this.api,
    required this.community,
  });
  final AuthApi api;
  final Map<String, dynamic> community;

  @override
  State<PostComposerPage> createState() => _PostComposerPageState();
}

class _PostComposerPageState extends State<PostComposerPage> {
  final title = TextEditingController();
  final body = TextEditingController();
  String? requestKey;
  String? error;
  bool saving = false;

  @override
  void dispose() {
    title.dispose();
    body.dispose();
    super.dispose();
  }

  Future<void> publish() async {
    if (saving) return;
    if (title.text.trim().isEmpty || body.text.trim().isEmpty) {
      setState(() => error = 'Escribe un título y el contenido.');
      return;
    }
    setState(() {
      saving = true;
      error = null;
    });
    try {
      requestKey ??= widget.api.newIdempotencyKey();
      await widget.api.publish(
        value(widget.community, 'id') as String,
        title.text.trim(),
        body.text.trim(),
        idempotencyKey: requestKey,
      );
      if (mounted) Navigator.pop(context, true);
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Nueva publicación')),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 24),
              children: [
                Row(
                  children: [
                    AminoAvatar(
                      label:
                          value(widget.community, 'name') as String? ??
                          'Comunidad',
                      radius: 19,
                      color: communityColorFor(widget.community),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            value(widget.community, 'name') as String? ??
                                'Comunidad',
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            'Publicación para tu comunidad',
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                TextField(
                  controller: title,
                  enabled: !saving,
                  maxLength: 120,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) {
                    requestKey = null;
                    if (error != null) setState(() => error = null);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Título',
                    hintText: 'Ponle un título a tu publicación',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: body,
                  enabled: !saving,
                  minLines: 8,
                  maxLines: 16,
                  maxLength: 12000,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) {
                    requestKey = null;
                    if (error != null) setState(() => error = null);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Tu publicación',
                    hintText: '¿Qué quieres compartir?',
                    alignLabelWithHint: true,
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                top: BorderSide(
                  color: Theme.of(
                    context,
                  ).colorScheme.outlineVariant.withValues(alpha: .5),
                ),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: SafeArea(
              top: false,
              child: FilledButton(
                onPressed: saving ? null : publish,
                child: saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Publicar'),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key, required this.api, required this.community});
  final AuthApi api;
  final Map<String, dynamic> community;
  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  List<dynamic> chats = [];
  bool loading = true;
  String? error;
  String get communityId => value(widget.community, 'id') as String;
  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.chats(communityId);
      if (mounted)
        setState(() {
          chats = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> create() async {
    final name = TextEditingController();
    var saving = false;
    String? dialogError;
    String? idempotencyKey;
    final accepted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, updateDialog) => AlertDialog(
          title: const Text('Nueva sala'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                enabled: !saving,
                maxLength: 60,
                onChanged: (_) => idempotencyKey = null,
                decoration: const InputDecoration(
                  labelText: 'Nombre de la sala',
                ),
              ),
              if (dialogError != null)
                Text(
                  dialogError!,
                  style: TextStyle(
                    color: Theme.of(dialogContext).colorScheme.error,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: saving
                  ? null
                  : () async {
                      if (name.text.trim().length < 2) {
                        updateDialog(
                          () =>
                              dialogError = 'Escribe al menos dos caracteres.',
                        );
                        return;
                      }
                      updateDialog(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        idempotencyKey ??= widget.api.newIdempotencyKey();
                        await widget.api.createChat(
                          communityId,
                          name.text,
                          idempotencyKey: idempotencyKey,
                        );
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext, true);
                        }
                      } on AuthException catch (e) {
                        if (dialogContext.mounted) {
                          updateDialog(() {
                            dialogError = e.message;
                            saving = false;
                          });
                        }
                      }
                    },
              child: Text(saving ? 'Creando…' : 'Crear'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    if (accepted == true) await refresh();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Salas de chat')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: create,
      icon: const Icon(Icons.add),
      label: const Text('Crear sala'),
    ),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        padding: const EdgeInsets.all(Spacing.medium),
        children: [
          if (loading) const LinearProgressIndicator(),
          AsyncStateBanner(
            loading: loading,
            error: error,
            empty: chats.isEmpty,
            emptyMessage: 'Aún no hay salas. Crea la primera.',
            onRetry: refresh,
          ),
          for (final item in chats)
            if (item is Map<String, dynamic>)
              Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => Navigator.push(
                    context,
                    aminoRoute(
                      '/chat/room',
                      ChatRoomPage(api: widget.api, chat: item),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xff7146de), Color(0xfff07898)],
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.forum_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value(item, 'name') as String? ?? 'Sala',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${value(item, 'participants') ?? 0} participantes',
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class JoinedChatsPage extends StatefulWidget {
  const JoinedChatsPage({super.key, required this.api});
  final AuthApi api;

  @override
  State<JoinedChatsPage> createState() => _JoinedChatsPageState();
}

class _JoinedChatsPageState extends State<JoinedChatsPage> {
  List<dynamic> rooms = [];
  bool loading = true;
  String? error;
  String? pendingLeaveId;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.joinedChats();
      if (mounted)
        setState(() {
          rooms = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> leave(Map<String, dynamic> room) async {
    final id = value(room, 'chat_id')?.toString();
    if (id == null) return;
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Abandonar sala'),
        content: Text(
          '¿Quieres abandonar ${value(room, 'chat_name') ?? 'esta sala'}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Abandonar'),
          ),
        ],
      ),
    );
    if (approved != true) return;
    try {
      await widget.api.leaveChat(id);
      pendingLeaveId = null;
      if (mounted)
        setState(
          () => rooms.removeWhere(
            (item) =>
                item is Map<String, dynamic> &&
                value(item, 'chat_id')?.toString() == id,
          ),
        );
    } on AuthException catch (e) {
      pendingLeaveId = id;
      if (mounted) setState(() => error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mis salas')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        padding: const EdgeInsets.all(Spacing.medium),
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            MaterialBanner(
              content: Text(error!),
              actions: [
                TextButton(
                  onPressed: loading
                      ? null
                      : pendingLeaveId == null
                      ? refresh
                      : () async {
                          final id = pendingLeaveId!;
                          try {
                            await widget.api.leaveChat(id);
                            pendingLeaveId = null;
                            await refresh();
                          } on AuthException catch (e) {
                            if (mounted) setState(() => error = e.message);
                          }
                        },
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          if (!loading && error == null && rooms.isEmpty)
            const AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: 'Aún no te has unido a ninguna sala.',
              onRetry: _noop,
            ),
          for (final raw in rooms)
            if (raw is Map<String, dynamic>)
              Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => Navigator.of(context).push(
                    aminoRoute(
                      '/chat/room',
                      ChatRoomPage(
                        api: widget.api,
                        chat: {
                          'id': value(raw, 'chat_id'),
                          'name': value(raw, 'chat_name'),
                        },
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xff7146de), Color(0xfff07898)],
                            ),
                            borderRadius: BorderRadius.circular(17),
                          ),
                          child: const Icon(
                            Icons.forum_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value(raw, 'chat_name') as String? ?? 'Sala',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${value(raw, 'community_name') ?? 'Comunidad'} · ${value(raw, 'participants') ?? 0} participantes',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                value(raw, 'last_message') as String? ??
                                    'Sin mensajes todavía',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (action) {
                            if (action == 'leave') leave(raw);
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'leave',
                              child: Text('Abandonar sala'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class ChatRoomPage extends StatefulWidget {
  const ChatRoomPage({super.key, required this.api, required this.chat});
  final AuthApi api;
  final Map<String, dynamic> chat;
  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final input = TextEditingController();
  final scroll = ScrollController();
  final messages = <Map<String, dynamic>>[];
  WebSocket? socket;
  StreamSubscription<dynamic>? subscription;
  bool loading = true;
  String? error;
  String? pendingNonce;
  String? pendingBody;
  int lastReadId = 0;
  int? pendingReadId;
  String get chatId => value(widget.chat, 'id') as String;
  @override
  void initState() {
    super.initState();
    open();
  }

  Future<void> open() async {
    await subscription?.cancel();
    final oldSocket = socket;
    socket = null;
    await oldSocket?.close();
    if (!mounted) return;
    setState(() {
      loading = true;
      error = null;
    });
    try {
      await widget.api.joinChat(chatId);
      socket = await widget.api.connectChat(chatId);
      subscription = socket!.listen(
        (data) {
          if (data is String) {
            try {
              final item = jsonDecode(data);
              if (item is Map<String, dynamic> && mounted)
                setState(() => _addMessage(item));
            } catch (_) {}
          }
        },
        onError: (_) {
          if (mounted)
            setState(() => error = 'Se perdió la conexión en tiempo real.');
        },
        onDone: () {
          if (mounted) setState(() => error = 'Chat desconectado.');
        },
      );
      int? lastId;
      for (final item in messages) {
        final id = int.tryParse(value(item, 'id')?.toString() ?? '');
        if (id != null && (lastId == null || id > lastId)) lastId = id;
      }
      final history = await widget.api.chatMessages(chatId, after: lastId);
      if (!mounted) return;
      setState(() {
        for (final item in history.whereType<Map<String, dynamic>>())
          _addMessage(item);
        loading = false;
      });
      await markLatestRead();
      _sendPending();
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    } on SocketException {
      if (mounted)
        setState(() {
          error = 'No se pudo conectar al chat.';
          loading = false;
        });
    } on WebSocketException {
      if (mounted)
        setState(() {
          error = 'No se pudo abrir la conexión segura del chat.';
          loading = false;
        });
    } on TimeoutException {
      if (mounted)
        setState(() {
          error = 'La conexión tardó demasiado.';
          loading = false;
        });
    }
  }

  void _addMessage(Map<String, dynamic> item) {
    final id = value(item, 'id')?.toString();
    if (id == null ||
        messages.any((existing) => value(existing, 'id')?.toString() == id))
      return;
    messages.add(item);
    messages.sort(
      (a, b) => (int.tryParse(value(a, 'id')?.toString() ?? '') ?? 0).compareTo(
        int.tryParse(value(b, 'id')?.toString() ?? '') ?? 0,
      ),
    );
    markLatestRead();
    final nonce = value(item, 'nonce')?.toString();
    if (nonce != null && nonce == pendingNonce) {
      final sentBody = pendingBody;
      pendingNonce = null;
      pendingBody = null;
      if (sentBody != null && input.text.trim() == sentBody) input.clear();
      error = null;
    }
  }

  Future<void> markLatestRead() async {
    var latest = pendingReadId ?? lastReadId;
    for (final item in messages) {
      final id = int.tryParse(value(item, 'id')?.toString() ?? '');
      if (id != null && id > latest) latest = id;
    }
    if (latest <= lastReadId) return;
    try {
      lastReadId = await widget.api.markChatRead(chatId, latest);
      pendingReadId = null;
    } on AuthException catch (e) {
      pendingReadId = latest;
      if (mounted) setState(() => error = e.message);
    }
  }

  void _sendPending() {
    final nonce = pendingNonce;
    final body = pendingBody;
    if (nonce == null || body == null || socket == null) return;
    try {
      widget.api.sendChatMessage(socket!, body, nonce);
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  Future<void> send() async {
    final body = input.text.trim();
    if (body.isEmpty || pendingNonce != null) return;
    pendingBody = body;
    pendingNonce = widget.api.newIdempotencyKey();
    _sendPending();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    subscription?.cancel();
    socket?.close();
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(value(widget.chat, 'name') as String? ?? 'Chat'),
    ),
    body: Column(
      children: [
        if (loading) const LinearProgressIndicator(),
        if (error != null)
          MaterialBanner(
            content: Text(error!),
            actions: [
              TextButton(onPressed: open, child: const Text('Reintentar')),
            ],
          ),
        Expanded(
          child: ListView.builder(
            controller: scroll,
            padding: const EdgeInsets.all(Spacing.medium),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final item = messages[index];
              return Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.sizeOf(context).width * .82,
                  ),
                  margin: const EdgeInsets.only(bottom: 9),
                  padding: const EdgeInsets.fromLTRB(14, 11, 16, 13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(19),
                      topRight: Radius.circular(19),
                      bottomRight: Radius.circular(19),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .035),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AminoAvatar(
                            label:
                                value(item, 'author') as String? ?? 'Usuario',
                            radius: 12,
                          ),
                          const SizedBox(width: 7),
                          Text(
                            value(item, 'author') as String? ?? 'Usuario',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        value(item, 'body') as String? ?? '',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(height: 1.35),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.small),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: input,
                    enabled: pendingNonce == null,
                    maxLength: 2000,
                    minLines: 1,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un mensaje',
                      counterText: '',
                    ),
                  ),
                ),
                IconButton(
                  onPressed: pendingNonce == null ? send : null,
                  icon: pendingNonce == null
                      ? const Icon(Icons.send)
                      : const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class CommentsPage extends StatefulWidget {
  const CommentsPage({
    super.key,
    required this.api,
    required this.post,
    this.currentAccountId,
  });
  final AuthApi api;
  final Map<String, dynamic> post;
  final String? currentAccountId;
  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class SessionsPage extends StatefulWidget {
  const SessionsPage({super.key, required this.api});
  final AuthApi api;

  @override
  State<SessionsPage> createState() => _SessionsPageState();
}

class CommunityMembersPage extends StatefulWidget {
  const CommunityMembersPage({
    super.key,
    required this.api,
    required this.communityId,
  });
  final AuthApi api;
  final String communityId;
  @override
  State<CommunityMembersPage> createState() => _CommunityMembersPageState();
}

class _CommunityMembersPageState extends State<CommunityMembersPage> {
  List<dynamic> members = [];
  final search = TextEditingController();
  String appliedQuery = '';
  bool leadersOnly = false;
  bool loading = true;
  String? error;
  Iterable<dynamic> get visibleMembers => members.where(
    (item) =>
        item is Map<String, dynamic> &&
        (!leadersOnly || item['role'] == 'leader'),
  );
  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.communityMembers(
        widget.communityId,
        query: appliedQuery,
      );
      if (mounted)
        setState(() {
          members = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  void submitSearch(String text) {
    setState(() => appliedQuery = text.trim());
    refresh();
  }

  Future<void> appointLeader(Map<String, dynamic> item) async {
    final name =
        item['alias'] as String? ??
        item['display_name'] as String? ??
        'este miembro';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nombrar líder'),
        content: Text('$name podrá ayudar a gestionar esta comunidad.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Nombrar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.appointCommunityLeader(
        widget.communityId,
        item['account_id'] as String,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$name ahora es líder de la comunidad.')),
      );
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo nombrar líder: ${e.message}')),
        );
      }
    }
  }

  Future<void> removeMember(Map<String, dynamic> item) async {
    final name =
        item['alias'] as String? ??
        item['display_name'] as String? ??
        'este miembro';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quitar miembro'),
        content: Text(
          'Se quitará a $name de la comunidad y perderá acceso a sus publicaciones privadas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Quitar miembro'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.removeCommunityMember(
        widget.communityId,
        item['account_id'] as String,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$name ya no pertenece a la comunidad.')),
      );
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo quitar a $name: ${e.message}')),
        );
      }
    }
  }

  Future<void> transferOwnership(Map<String, dynamic> item) async {
    final name =
        item['alias'] as String? ??
        item['display_name'] as String? ??
        'este líder';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transferir propiedad'),
        content: Text(
          '$name pasará a ser propietario. Tú seguirás como líder y podrás salir después.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Transferir propiedad'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.transferCommunityOwner(
        widget.communityId,
        item['account_id'] as String,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$name ahora es propietario de la comunidad.')),
      );
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No se pudo transferir la propiedad: ${e.message}'),
          ),
        );
      }
    }
  }

  Future<void> revokeLeader(Map<String, dynamic> item) async {
    final name =
        item['alias'] as String? ??
        item['display_name'] as String? ??
        'este líder';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quitar rol de líder'),
        content: Text('$name conservará su membresía como miembro normal.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Quitar rol'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.revokeCommunityLeader(
        widget.communityId,
        item['account_id'] as String,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$name ahora es miembro normal.')));
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo cambiar el rol: ${e.message}')),
        );
      }
    }
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Miembros (${members.length})')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(Spacing.medium),
            child: TextField(
              controller: search,
              textInputAction: TextInputAction.search,
              onSubmitted: submitSearch,
              decoration: InputDecoration(
                labelText: 'Buscar miembros',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Limpiar búsqueda',
                  onPressed: () {
                    search.clear();
                    submitSearch('');
                  },
                  icon: const Icon(Icons.clear),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.medium),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilterChip(
                avatar: const Icon(Icons.admin_panel_settings_outlined),
                label: const Text('Solo líderes'),
                selected: leadersOnly,
                onSelected: (selected) =>
                    setState(() => leadersOnly = selected),
              ),
            ),
          ),
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: refresh,
            ),
          if (!loading && error == null && visibleMembers.isEmpty)
            AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: leadersOnly
                  ? 'No hay líderes que coincidan con esta búsqueda.'
                  : 'Todavía no hay miembros.',
              onRetry: refresh,
            ),
          for (final item in visibleMembers)
            if (item is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: AminoAvatar(
                    label:
                        item['alias'] as String? ??
                        item['display_name'] as String? ??
                        'Miembro',
                    radius: 21,
                    color: item['role'] == 'leader'
                        ? const Color(0xffc58330)
                        : null,
                  ),
                  title: Text(
                    item['alias'] as String? ??
                        item['display_name'] as String? ??
                        'Miembro',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    item['role'] == 'leader'
                        ? 'Líder de la comunidad'
                        : 'Miembro',
                  ),
                  trailing:
                      item['can_manage'] == true && item['is_owner'] != true
                      ? PopupMenuButton<String>(
                          tooltip: 'Gestionar miembro',
                          onSelected: loading
                              ? null
                              : (action) => switch (action) {
                                  'leader' => appointLeader(item),
                                  'remove' => removeMember(item),
                                  'transfer' => transferOwnership(item),
                                  _ => revokeLeader(item),
                                },
                          itemBuilder: (context) => item['role'] == 'leader'
                              ? const [
                                  PopupMenuItem(
                                    value: 'transfer',
                                    child: Text('Transferir propiedad'),
                                  ),
                                  PopupMenuItem(
                                    value: 'revoke',
                                    child: Text('Quitar rol de líder'),
                                  ),
                                ]
                              : const [
                                  PopupMenuItem(
                                    value: 'leader',
                                    child: Text('Nombrar líder'),
                                  ),
                                  PopupMenuItem(
                                    value: 'remove',
                                    child: Text('Quitar miembro'),
                                  ),
                                ],
                        )
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.push(
                    context,
                    aminoRoute(
                      '/communities/profile',
                      CommunityProfilePage(
                        api: widget.api,
                        communityId: widget.communityId,
                        accountId: item['account_id'] as String,
                      ),
                    ),
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class CommunityModerationPage extends StatefulWidget {
  const CommunityModerationPage({
    super.key,
    required this.api,
    required this.communityId,
  });
  final AuthApi api;
  final String communityId;

  @override
  State<CommunityModerationPage> createState() =>
      _CommunityModerationPageState();
}

class _CommunityModerationPageState extends State<CommunityModerationPage> {
  List<dynamic> events = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.communityModerationEvents(
        widget.communityId,
      );
      if (mounted)
        setState(() {
          events = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  String actionLabel(String action) => switch (action) {
    'leader_added' => 'nombró líder a',
    'leader_removed' => 'quitó el rol de líder a',
    'member_removed' => 'retiró a',
    'ownership_transferred' => 'transfirió la propiedad a',
    _ => 'actualizó a',
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Historial de moderación')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: refresh,
            ),
          if (!loading && error == null && events.isEmpty)
            const AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: 'Todavía no hay acciones de moderación.',
              onRetry: _noop,
            ),
          for (final event in events)
            if (event is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xffffefcf),
                    child: Icon(
                      Icons.admin_panel_settings_rounded,
                      color: Color(0xffa45b00),
                    ),
                  ),
                  title: Text(
                    '${event['actor_name'] as String? ?? 'Líder'} ${actionLabel(event['action'] as String? ?? '')} ${event['target_name'] as String? ?? 'miembro'}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    DateTime.tryParse(
                          event['created_at'] as String? ?? '',
                        )?.toLocal().toString() ??
                        '',
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class CommunityFeedbackPage extends StatefulWidget {
  const CommunityFeedbackPage({
    super.key,
    required this.api,
    required this.communityId,
    required this.canReview,
  });
  final AuthApi api;
  final String communityId;
  final bool canReview;

  @override
  State<CommunityFeedbackPage> createState() => _CommunityFeedbackPageState();
}

class _CommunityFeedbackPageState extends State<CommunityFeedbackPage> {
  final body = TextEditingController();
  String category = 'idea';
  bool sending = false;

  @override
  void dispose() {
    body.dispose();
    super.dispose();
  }

  Future<void> send() async {
    final text = body.text.trim();
    if (text.runes.length < 20) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cuéntanos un poco más: mínimo 20 caracteres.'),
        ),
      );
      return;
    }
    setState(() => sending = true);
    try {
      await widget.api.submitCommunityFeedback(
        widget.communityId,
        category,
        text,
      );
      if (!mounted) return;
      body.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gracias. Tu feedback quedó guardado.')),
      );
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('No se pudo enviar el feedback: ${e.message}'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Feedback de beta'),
      actions: [
        if (widget.canReview)
          IconButton(
            tooltip: 'Ver feedback recibido',
            icon: const Icon(Icons.inbox_outlined),
            onPressed: () => Navigator.push(
              context,
              aminoRoute(
                '/communities/feedback/inbox',
                CommunityFeedbackInboxPage(
                  api: widget.api,
                  communityId: widget.communityId,
                ),
              ),
            ),
          ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(Spacing.medium),
      children: [
        const Text(
          'Comparte errores e ideas para mejorar esta comunidad. El equipo de líderes podrá leer los envíos.',
        ),
        const SizedBox(height: Spacing.medium),
        DropdownButtonFormField<String>(
          value: category,
          decoration: const InputDecoration(labelText: 'Tipo de feedback'),
          items: const [
            DropdownMenuItem(value: 'idea', child: Text('Idea')),
            DropdownMenuItem(value: 'bug', child: Text('Problema o error')),
            DropdownMenuItem(value: 'other', child: Text('Otro')),
          ],
          onChanged: sending
              ? null
              : (value) => setState(() => category = value ?? 'idea'),
        ),
        const SizedBox(height: Spacing.medium),
        TextField(
          controller: body,
          minLines: 5,
          maxLines: 10,
          maxLength: 2000,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Cuéntanos qué pasó o qué mejorarías',
            alignLabelWithHint: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: Spacing.medium),
        FilledButton.icon(
          onPressed: sending ? null : send,
          icon: sending
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.send_outlined),
          label: Text(sending ? 'Enviando…' : 'Enviar feedback'),
        ),
        const SizedBox(height: Spacing.small),
        const Text('Puedes enviar hasta 5 comentarios por hora.'),
        const SizedBox(height: Spacing.medium),
        OutlinedButton.icon(
          onPressed: () => Navigator.push(
            context,
            aminoRoute(
              '/communities/feedback/mine',
              MyCommunityFeedbackPage(
                api: widget.api,
                communityId: widget.communityId,
              ),
            ),
          ),
          icon: const Icon(Icons.manage_search_outlined),
          label: const Text('Mis comentarios'),
        ),
      ],
    ),
  );
}

class CommunityFeedbackInboxPage extends StatefulWidget {
  const CommunityFeedbackInboxPage({
    super.key,
    required this.api,
    required this.communityId,
  });
  final AuthApi api;
  final String communityId;

  @override
  State<CommunityFeedbackInboxPage> createState() =>
      _CommunityFeedbackInboxPageState();
}

class _CommunityFeedbackInboxPageState
    extends State<CommunityFeedbackInboxPage> {
  List<dynamic> entries = [];
  Map<String, dynamic> counts = {};
  String statusFilter = '';
  String categoryFilter = '';
  bool loading = true;
  bool updating = false;
  String? error;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await Future.wait([
        widget.api.communityFeedback(
          widget.communityId,
          status: statusFilter,
          category: categoryFilter,
        ),
        widget.api.communityFeedbackCounts(widget.communityId),
      ]);
      if (mounted) {
        setState(() {
          entries = result[0] as List<dynamic>;
          counts = result[1] as Map<String, dynamic>;
          loading = false;
        });
      }
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  String statusLabel(String status) => switch (status) {
    'reviewed' => 'Revisado',
    'resolved' => 'Resuelto',
    _ => 'Nuevo',
  };

  String emptyMessage() {
    if ((counts['total'] as int? ?? 0) == 0) {
      return 'Todavía no se ha enviado feedback a esta comunidad.';
    }
    final filters = <String>[];
    if (statusFilter.isNotEmpty) {
      filters.add('estado ${statusLabel(statusFilter).toLowerCase()}');
    }
    if (categoryFilter.isNotEmpty) {
      filters.add(
        'categoría ${categoryFilter == 'bug'
            ? 'problema'
            : categoryFilter == 'idea'
            ? 'idea'
            : 'otro'}',
      );
    }
    return 'No hay feedback con ${filters.join(' y ')}. Prueba otro filtro.';
  }

  void selectStatus(String status) {
    setState(() => statusFilter = status);
    refresh();
  }

  void selectCategory(String category) {
    setState(() => categoryFilter = category);
    refresh();
  }

  Future<void> updateStatus(String id, String status) async {
    setState(() => updating = true);
    try {
      await widget.api.updateCommunityFeedbackStatus(
        widget.communityId,
        id,
        status,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Feedback marcado como ${statusLabel(status).toLowerCase()}.',
          ),
        ),
      );
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo actualizar: ${e.message}')),
        );
      }
    } finally {
      if (mounted) setState(() => updating = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Feedback recibido'),
          Text(
            '${counts['new'] ?? 0} nuevos',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    ),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: refresh,
            ),
          Padding(
            padding: const EdgeInsets.all(Spacing.medium),
            child: Wrap(
              spacing: Spacing.small,
              children: [
                ChoiceChip(
                  label: Text('Todos (${counts['total'] ?? 0})'),
                  selected: statusFilter.isEmpty,
                  onSelected: (_) => selectStatus(''),
                ),
                ChoiceChip(
                  label: Text('Nuevos (${counts['new'] ?? 0})'),
                  selected: statusFilter == 'new',
                  onSelected: (_) => selectStatus('new'),
                ),
                ChoiceChip(
                  label: Text('Revisados (${counts['reviewed'] ?? 0})'),
                  selected: statusFilter == 'reviewed',
                  onSelected: (_) => selectStatus('reviewed'),
                ),
                ChoiceChip(
                  label: Text('Resueltos (${counts['resolved'] ?? 0})'),
                  selected: statusFilter == 'resolved',
                  onSelected: (_) => selectStatus('resolved'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Spacing.medium),
            child: Wrap(
              spacing: Spacing.small,
              children: [
                ChoiceChip(
                  label: Text('Todas las categorías (${counts['total'] ?? 0})'),
                  selected: categoryFilter.isEmpty,
                  onSelected: (_) => selectCategory(''),
                ),
                ChoiceChip(
                  label: Text('Problemas (${counts['bug'] ?? 0})'),
                  selected: categoryFilter == 'bug',
                  onSelected: (_) => selectCategory('bug'),
                ),
                ChoiceChip(
                  label: Text('Ideas (${counts['idea'] ?? 0})'),
                  selected: categoryFilter == 'idea',
                  onSelected: (_) => selectCategory('idea'),
                ),
                ChoiceChip(
                  label: Text('Otros (${counts['other'] ?? 0})'),
                  selected: categoryFilter == 'other',
                  onSelected: (_) => selectCategory('other'),
                ),
              ],
            ),
          ),
          if (!loading && error == null && entries.isEmpty)
            AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: emptyMessage(),
              onRetry: refresh,
            ),
          for (final entry in entries)
            if (entry is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: AminoAvatar(
                    label: entry['display_name'] as String? ?? 'Miembro',
                    radius: 21,
                  ),
                  title: Text(
                    '${entry['display_name'] as String? ?? 'Miembro'} · ${entry['category'] == 'bug'
                        ? 'Problema'
                        : entry['category'] == 'idea'
                        ? 'Idea'
                        : 'Otro'}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${entry['body'] as String? ?? ''}\n${DateTime.tryParse(entry['created_at'] as String? ?? '')?.toLocal().toString() ?? ''}',
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    tooltip: 'Actualizar estado',
                    onSelected: updating
                        ? null
                        : (status) =>
                              updateStatus(entry['id'] as String, status),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'new', child: Text('Marcar nuevo')),
                      PopupMenuItem(
                        value: 'reviewed',
                        child: Text('Marcar revisado'),
                      ),
                      PopupMenuItem(
                        value: 'resolved',
                        child: Text('Marcar resuelto'),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class MyCommunityFeedbackPage extends StatefulWidget {
  const MyCommunityFeedbackPage({
    super.key,
    required this.api,
    required this.communityId,
  });
  final AuthApi api;
  final String communityId;

  @override
  State<MyCommunityFeedbackPage> createState() =>
      _MyCommunityFeedbackPageState();
}

class _MyCommunityFeedbackPageState extends State<MyCommunityFeedbackPage> {
  List<dynamic> entries = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.myCommunityFeedback(widget.communityId);
      if (mounted)
        setState(() {
          entries = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  String statusLabel(String status) => switch (status) {
    'reviewed' => 'Revisado',
    'resolved' => 'Resuelto',
    _ => 'Nuevo',
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Mis comentarios (${entries.length})')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: refresh,
            ),
          if (!loading && error == null && entries.isEmpty)
            const AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: 'Todavía no has enviado comentarios.',
              onRetry: _noop,
            ),
          for (final entry in entries)
            if (entry is Map<String, dynamic>)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          AminoAvatar(label: 'Tú', radius: 21),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${entry['category'] == 'bug'
                                  ? 'Problema'
                                  : entry['category'] == 'idea'
                                  ? 'Idea'
                                  : 'Otro'} · ${statusLabel(entry['status'] as String? ?? 'new')}',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        entry['body'] as String? ?? '',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${DateTime.tryParse(entry['created_at'] as String? ?? '')?.toLocal().toString() ?? ''}${entry['reviewer_name'] == null ? '' : ' · Revisado por ${entry['reviewer_name']}'}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class CommunityInvitesPage extends StatefulWidget {
  const CommunityInvitesPage({
    super.key,
    required this.api,
    required this.communityId,
  });
  final AuthApi api;
  final String communityId;

  @override
  State<CommunityInvitesPage> createState() => _CommunityInvitesPageState();
}

class _CommunityInvitesPageState extends State<CommunityInvitesPage> {
  List<dynamic> invites = [];
  String? createdLink;
  bool loading = true;
  bool creating = false;
  String? error;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.communityInvites(widget.communityId);
      if (mounted)
        setState(() {
          invites = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> createInvite() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Crear enlace de invitación'),
        content: const Text(
          'El enlace permitirá entrar a un máximo de 50 personas y caducará en 30 días. Se mostrará una sola vez.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Crear enlace'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => creating = true);
    try {
      final result = await widget.api.createCommunityInvite(widget.communityId);
      if (!mounted) return;
      setState(() => createdLink = result['invite_url'] as String?);
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo crear el enlace: ${e.message}')),
        );
      }
    } finally {
      if (mounted) setState(() => creating = false);
    }
  }

  Future<void> copyLink() async {
    final link = createdLink;
    if (link == null) return;
    await Clipboard.setData(ClipboardData(text: link));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enlace copiado. Compártelo con quien quieras invitar.',
          ),
        ),
      );
    }
  }

  Future<void> revokeInvite(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Revocar invitación'),
        content: const Text('Quien tenga el enlace ya no podrá usarlo.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Revocar'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await widget.api.revokeCommunityInvite(widget.communityId, id);
      await refresh();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo revocar: ${e.message}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Invitaciones')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(Spacing.medium),
            child: FilledButton.icon(
              onPressed: creating ? null : createInvite,
              icon: creating
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.link),
              label: Text(creating ? 'Creando enlace…' : 'Crear invitación'),
            ),
          ),
          if (createdLink != null)
            Card(
              margin: const EdgeInsets.symmetric(horizontal: Spacing.medium),
              child: Padding(
                padding: const EdgeInsets.all(Spacing.medium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Enlace listo para compartir'),
                    const SizedBox(height: Spacing.small),
                    SelectableText(createdLink!),
                    const SizedBox(height: Spacing.small),
                    OutlinedButton.icon(
                      onPressed: copyLink,
                      icon: const Icon(Icons.copy),
                      label: const Text('Copiar enlace'),
                    ),
                  ],
                ),
              ),
            ),
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: refresh,
            ),
          if (!loading && error == null && invites.isEmpty)
            const AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: 'Todavía no hay invitaciones.',
              onRetry: _noop,
            ),
          for (final invite in invites)
            if (invite is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: invite['revoked_at'] == null
                        ? const Color(0xffe6f7ee)
                        : const Color(0xfff0edf3),
                    child: Icon(
                      invite['revoked_at'] == null
                          ? Icons.link_rounded
                          : Icons.link_off_rounded,
                      color: invite['revoked_at'] == null
                          ? const Color(0xff198754)
                          : Colors.grey,
                    ),
                  ),
                  title: Text(
                    invite['revoked_at'] == null
                        ? 'Invitación activa'
                        : 'Invitación revocada',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${invite['used_count']} de ${invite['max_uses']} usos · Caduca ${DateTime.tryParse(invite['expires_at'] as String? ?? '')?.toLocal().toString() ?? ''}',
                  ),
                  trailing: invite['revoked_at'] == null
                      ? IconButton(
                          tooltip: 'Revocar invitación',
                          onPressed: () => revokeInvite(invite['id'] as String),
                          icon: const Icon(Icons.link_off_outlined),
                        )
                      : null,
                ),
              ),
        ],
      ),
    ),
  );
}

class InviteAcceptancePage extends StatefulWidget {
  const InviteAcceptancePage({
    super.key,
    required this.api,
    required this.token,
  });
  final AuthApi api;
  final String token;

  @override
  State<InviteAcceptancePage> createState() => _InviteAcceptancePageState();
}

class _InviteAcceptancePageState extends State<InviteAcceptancePage> {
  Map<String, dynamic>? community;
  String? error;
  bool loading = true;
  bool accepting = false;
  bool joined = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final result = await widget.api.previewCommunityInvite(widget.token);
      if (mounted)
        setState(() {
          community = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> accept() async {
    setState(() => accepting = true);
    try {
      await widget.api.acceptCommunityInvite(widget.token);
      if (mounted)
        setState(() {
          joined = true;
          accepting = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          accepting = false;
        });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Invitación a comunidad')),
    body: loading
        ? const Center(child: CircularProgressIndicator())
        : error != null
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.large),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.link_off_rounded,
                          color: Theme.of(context).colorScheme.error,
                          size: 29,
                        ),
                      ),
                      const SizedBox(height: 13),
                      Text(
                        'Esta invitación ya no está disponible',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w900),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        error!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        : joined
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.large),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 62,
                        height: 62,
                        decoration: const BoxDecoration(
                          color: Color(0xffe6f7ee),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: Color(0xff198754),
                          size: 34,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '¡Ya eres parte!',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Te has unido a ${community?['name'] ?? 'la comunidad'}.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 17),
                      FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Volver a Amino'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        : ListView(
            padding: const EdgeInsets.all(Spacing.large),
            children: [
              Container(
                padding: const EdgeInsets.all(23),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff6237d8), Color(0xfff07898)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.group_add_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 17),
                    Text(
                      'Te invitaron a una comunidad',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white.withValues(alpha: .85),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      community?['name'] as String? ?? 'Comunidad',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Conoce tu nuevo espacio',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 9),
                      Text(
                        (community?['description'] as String?)
                                    ?.trim()
                                    .isNotEmpty ==
                                true
                            ? community!['description'] as String
                            : 'Aquí podrás conocer a personas que comparten tus intereses.',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                      const SizedBox(height: 12),
                      Chip(
                        avatar: Icon(
                          community?['visibility'] == 'private'
                              ? Icons.lock_rounded
                              : Icons.public_rounded,
                          size: 18,
                        ),
                        label: Text(
                          community?['visibility'] == 'private'
                              ? 'Comunidad privada · tienes invitación'
                              : 'Comunidad pública',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: Spacing.large),
              FilledButton.icon(
                onPressed: accepting ? null : accept,
                icon: accepting
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.group_add_outlined),
                label: Text(accepting ? 'Uniéndote…' : 'Unirme a la comunidad'),
              ),
            ],
          ),
  );
}

class CommunityProfilePage extends StatefulWidget {
  const CommunityProfilePage({
    super.key,
    required this.api,
    required this.communityId,
    required this.accountId,
  });
  final AuthApi api;
  final String communityId;
  final String accountId;

  @override
  State<CommunityProfilePage> createState() => _CommunityProfilePageState();
}

class _CommunityProfilePageState extends State<CommunityProfilePage> {
  Map<String, dynamic>? profile;
  String? error;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final result = await widget.api.communityProfile(
        widget.communityId,
        widget.accountId,
      );
      if (mounted)
        setState(() {
          profile = result;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          loading = false;
          error = e.message;
        });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Perfil en la comunidad')),
    body: loading
        ? const Center(child: CircularProgressIndicator())
        : error != null
        ? Center(
            child: AsyncStateBanner(
              loading: false,
              error: error,
              empty: false,
              emptyMessage: '',
              onRetry: load,
            ),
          )
        : ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 32),
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff6037d5), Color(0xff9061ea)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(28)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
                child: Column(
                  children: [
                    AminoAvatar(
                      label:
                          profile?['alias'] as String? ??
                          profile?['display_name'] as String? ??
                          'Miembro',
                      radius: 42,
                      color: const Color(0xffb992ff),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile?['alias'] as String? ??
                          profile?['display_name'] as String? ??
                          'Miembro',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    if (profile?['alias'] != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        profile?['display_name'] as String? ?? '',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: .82),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .16),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'MIEMBRO DE LA COMUNIDAD',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sobre mí',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        (profile?['bio'] as String?)?.trim().isNotEmpty == true
                            ? profile!['bio'] as String
                            : 'Todavía no ha añadido una biografía.',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.translate_rounded),
                  title: const Text('Idioma'),
                  subtitle: Text(profile?['language'] as String? ?? 'es'),
                ),
              ),
            ],
          ),
  );
}

class _SessionsPageState extends State<SessionsPage> {
  List<dynamic> sessions = [];
  String? error;
  bool loading = true;
  String? revoking;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    try {
      final result = await widget.api.sessions();
      if (mounted)
        setState(() {
          sessions = result;
          loading = false;
          error = null;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          loading = false;
          error = e.message;
        });
    }
  }

  Future<void> revoke(Map<String, dynamic> session) async {
    final id = session['id'] as String?;
    if (id == null || session['current'] == true || revoking != null) return;
    setState(() {
      revoking = id;
      error = null;
    });
    try {
      await widget.api.revokeSession(id);
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => revoking = null);
    }
  }

  String sessionDate(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '');
    if (date == null) return 'Fecha no disponible';
    final local = date.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$day/$month/${local.year} · $hour:$minute';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Dispositivos conectados')),
    body: RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        children: [
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            Padding(
              padding: const EdgeInsets.all(Spacing.medium),
              child: Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (!loading && sessions.isEmpty && error == null)
            const AsyncStateBanner(
              loading: false,
              error: null,
              empty: true,
              emptyMessage: 'No hay sesiones activas.',
              onRetry: _noop,
            ),
          for (final item in sessions)
            if (item is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item['current'] == true
                        ? const Color(0xffe6f7ee)
                        : const Color(0xffeee6ff),
                    child: Icon(
                      Icons.devices_rounded,
                      color: item['current'] == true
                          ? const Color(0xff198754)
                          : const Color(0xff6237d8),
                    ),
                  ),
                  title: Text(
                    '${item['device'] ?? 'Dispositivo'}${item['current'] == true ? ' · Este dispositivo' : ''}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text('Inicio: ${sessionDate(item['created_at'])}'),
                  trailing: item['current'] == true
                      ? const Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xff198754),
                        )
                      : IconButton(
                          tooltip: 'Cerrar esta sesión',
                          onPressed: revoking == null
                              ? () => revoke(item)
                              : null,
                          icon: revoking == item['id']
                              ? const SizedBox.square(
                                  dimension: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.logout),
                        ),
                ),
              ),
        ],
      ),
    ),
  );
}

class _CommentsPageState extends State<CommentsPage> {
  List<dynamic> comments = [];
  final body = TextEditingController();
  String? error;
  bool loading = true;
  bool sending = false;
  String? idempotencyKey;
  String? replyTo;
  String? pendingDeleteId;
  String get postId => value(widget.post, 'id') as String;
  @override
  void initState() {
    super.initState();
    refresh();
  }

  @override
  void dispose() {
    body.dispose();
    super.dispose();
  }

  Future<void> refresh() async {
    try {
      final result = await widget.api.comments(postId);
      if (mounted)
        setState(() {
          comments = result;
          loading = false;
          error = null;
        });
    } on AuthException catch (e) {
      if (mounted)
        setState(() {
          error = e.message;
          loading = false;
        });
    }
  }

  Future<void> send() async {
    if (sending || body.text.trim().isEmpty) return;
    setState(() {
      sending = true;
      error = null;
    });
    try {
      idempotencyKey ??= widget.api.newIdempotencyKey();
      if (replyTo == null) {
        await widget.api.comment(
          postId,
          body.text,
          idempotencyKey: idempotencyKey,
        );
      } else {
        await widget.api.replyComment(
          postId,
          replyTo!,
          body.text,
          idempotencyKey: idempotencyKey,
        );
      }
      body.clear();
      idempotencyKey = null;
      replyTo = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  Future<void> retryCommentsAction() async {
    final id = pendingDeleteId;
    if (id != null) {
      try {
        await widget.api.deleteComment(id);
        pendingDeleteId = null;
        await refresh();
      } on AuthException catch (e) {
        if (mounted) setState(() => error = e.message);
      }
    } else if (body.text.trim().isNotEmpty) {
      await send();
    } else {
      await refresh();
    }
  }

  Future<void> deleteOwnComment(Map<String, dynamic> item) async {
    final id = value(item, 'id')?.toString();
    if (id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar comentario'),
        content: const Text('El comentario dejará de aparecer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    pendingDeleteId = id;
    try {
      await widget.api.deleteComment(id);
      pendingDeleteId = null;
      await refresh();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Comentarios')),
    body: Column(
      children: [
        if (loading) const LinearProgressIndicator(),
        if (error != null)
          MaterialBanner(
            content: Text(error!),
            actions: [
              TextButton(
                onPressed: sending ? null : retryCommentsAction,
                child: Text(
                  pendingDeleteId != null
                      ? 'Reintentar eliminación'
                      : body.text.trim().isNotEmpty
                      ? 'Reintentar comentario'
                      : 'Cargar comentarios',
                ),
              ),
            ],
          ),
        Expanded(
          child: ListView(
            children: [
              for (final item in comments)
                if (item is Map<String, dynamic>)
                  Padding(
                    padding: EdgeInsets.only(
                      left: value(item, 'parent_comment_id') == null
                          ? 0
                          : Spacing.large,
                    ),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AminoAvatar(
                              label:
                                  value(item, 'author') as String? ?? 'Miembro',
                              radius: 18,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    value(item, 'author') as String? ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    value(item, 'body') as String? ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(height: 1.35),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (value(item, 'parent_comment_id') == null)
                                  IconButton(
                                    tooltip: 'Responder',
                                    icon: const Icon(Icons.reply_rounded),
                                    onPressed: () => setState(() {
                                      replyTo = value(item, 'id')?.toString();
                                      idempotencyKey = null;
                                    }),
                                  ),
                                if (widget.currentAccountId != null &&
                                    value(item, 'author_id') ==
                                        widget.currentAccountId)
                                  IconButton(
                                    tooltip: 'Eliminar comentario',
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () => deleteOwnComment(item),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
        SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .04),
                  blurRadius: 16,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            padding: const EdgeInsets.all(Spacing.medium),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: body,
                    enabled: !sending,
                    maxLength: 2000,
                    onChanged: (_) {
                      idempotencyKey = null;
                      if (error != null) setState(() => error = null);
                    },
                    decoration: InputDecoration(
                      hintText: replyTo == null
                          ? 'Escribe un comentario'
                          : 'Escribe una respuesta',
                      counterText: '',
                    ),
                  ),
                ),
                IconButton(
                  onPressed: sending ? null : send,
                  icon: sending
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key, required this.api, this.embedded = false});
  final AuthApi api;
  final bool embedded;
  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final query = TextEditingController();
  List<dynamic> results = [];
  String? error;
  bool loading = false;
  String? joiningCommunityId;
  String sort = 'recent';
  int searchRevision = 0;

  @override
  void initState() {
    super.initState();
    search();
  }

  Future<void> search() async {
    final revision = ++searchRevision;
    final requestedQuery = query.text;
    final requestedSort = sort;
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final found = await widget.api.discover(
        requestedQuery,
        sort: requestedSort,
      );
      if (mounted && revision == searchRevision)
        setState(() {
          results = found;
          loading = false;
        });
    } on AuthException catch (e) {
      if (mounted && revision == searchRevision)
        setState(() {
          error = e.message;
          loading = false;
        });
    } on Object {
      if (mounted && revision == searchRevision)
        setState(() {
          error = 'No se pudo cargar la búsqueda. Inténtalo otra vez.';
          loading = false;
        });
    }
  }

  Future<void> join(Map<String, dynamic> item) async {
    final communityId = value(item, 'id') as String;
    if (joiningCommunityId != null) return;
    setState(() => joiningCommunityId = communityId);
    try {
      final membership = await widget.api.joinCommunity(communityId);
      if (value(membership, 'status') != 'active') {
        throw const AuthException('No se pudo confirmar la membresía.');
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Te has unido a ' +
                  (value(item, 'name') as String? ?? 'la comunidad'),
            ),
          ),
        );
        await search();
      }
    } on AuthException catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => joiningCommunityId = null);
    }
  }

  Future<void> preview(Map<String, dynamic> item) async {
    final shouldJoin = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final name = value(item, 'name') as String? ?? 'Comunidad';
        final description = (value(item, 'description') as String? ?? '')
            .trim();
        final rules = (value(item, 'rules') as String? ?? '').trim();
        final slug = value(item, 'slug') as String? ?? '';
        final members = value(item, 'members') ?? 0;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              Spacing.large,
              Spacing.small,
              Spacing.large,
              Spacing.large,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(19),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          communityColorFor(item),
                          Color.lerp(
                            communityColorFor(item),
                            const Color(0xff211536),
                            .22,
                          )!,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .2),
                                borderRadius: BorderRadius.circular(17),
                              ),
                              child: const Icon(
                                Icons.auto_awesome_rounded,
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: Theme.of(sheetContext)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                        ),
                                  ),
                                  Text(
                                    'amino/$slug',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: .82,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Text(
                          description.isEmpty
                              ? 'Esta comunidad aún no tiene descripción.'
                              : description,
                          style: Theme.of(sheetContext).textTheme.bodyMedium
                              ?.copyWith(color: Colors.white, height: 1.4),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Icon(
                              Icons.people_alt_rounded,
                              size: 18,
                              color: Colors.white.withValues(alpha: .9),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '$members miembros',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(
                              Icons.public_rounded,
                              size: 17,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              'Pública',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (rules.isNotEmpty) ...[
                    const SizedBox(height: Spacing.medium),
                    Card(
                      color: communityColorFor(item).withValues(alpha: .08),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.rule_rounded,
                                  color: communityColorFor(item),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Reglas de la comunidad',
                                  style: Theme.of(sheetContext)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w900),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              rules,
                              style: Theme.of(
                                sheetContext,
                              ).textTheme.bodyMedium?.copyWith(height: 1.4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: Spacing.large),
                  FilledButton.icon(
                    onPressed: joiningCommunityId != null
                        ? null
                        : () => Navigator.pop(sheetContext, true),
                    icon: const Icon(Icons.group_add_outlined),
                    label: const Text('Unirme a la comunidad'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (shouldJoin == true && mounted) await join(item);
  }

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ENCUENTRA TU GENTE',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: const Color(0xff7954cc),
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '¿Qué te apasiona?',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(Spacing.medium),
          child: TextField(
            controller: query,
            textInputAction: TextInputAction.search,
            onSubmitted: loading ? null : (_) => search(),
            decoration: InputDecoration(
              labelText: 'Buscar comunidades',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: loading ? null : search,
                icon: const Icon(Icons.arrow_forward),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            Spacing.medium,
            0,
            Spacing.medium,
            Spacing.small,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'recent',
                  label: Text('Recientes'),
                  icon: Icon(Icons.schedule),
                ),
                ButtonSegment(
                  value: 'popular',
                  label: Text('Más miembros'),
                  icon: Icon(Icons.people_outline),
                ),
              ],
              selected: {sort},
              onSelectionChanged: loading
                  ? null
                  : (selected) {
                      setState(() => sort = selected.first);
                      search();
                    },
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: search,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                AsyncStateBanner(
                  loading: loading,
                  error: error,
                  empty: !loading && error == null && results.isEmpty,
                  emptyMessage: query.text.trim().isEmpty
                      ? 'Aún no hay comunidades públicas para explorar.'
                      : 'No encontramos comunidades con ese nombre. Prueba otra búsqueda.',
                  onRetry: search,
                ),
                for (final item in results)
                  if (item is Map<String, dynamic>)
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => preview(item),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 74,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    communityColorFor(item),
                                    Color.lerp(
                                      communityColorFor(item),
                                      const Color(0xff211536),
                                      .24,
                                    )!,
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                children: [
                                  AminoAvatar(
                                    label:
                                        value(item, 'name') as String? ??
                                        'Comunidad',
                                    radius: 25,
                                    color: communityColorFor(item),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      value(item, 'name') as String? ??
                                          'Comunidad',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w900,
                                          ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                15,
                                13,
                                15,
                                15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.people_alt_rounded,
                                        size: 16,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        '${value(item, 'members') ?? 0} miembros',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '· amino/${value(item, 'slug') ?? ''}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                  if ((value(item, 'description') as String? ??
                                          '')
                                      .trim()
                                      .isNotEmpty) ...[
                                    const SizedBox(height: 7),
                                    Text(
                                      value(item, 'description') as String,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child:
                                        joiningCommunityId == value(item, 'id')
                                        ? const LinearProgressIndicator()
                                        : OutlinedButton.icon(
                                            onPressed:
                                                loading ||
                                                    joiningCommunityId != null
                                                ? null
                                                : () => preview(item),
                                            icon: const Icon(
                                              Icons.group_add_outlined,
                                            ),
                                            label: const Text(
                                              'Conocer comunidad',
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
    return widget.embedded
        ? content
        : Scaffold(
            appBar: AppBar(title: const Text('Explorar comunidades')),
            body: content,
          );
  }
}

Color communityColorFor(Map<String, dynamic> item) {
  final raw = value(item, 'accent_color') as String? ?? '#6750A4';
  final hex = raw.replaceFirst('#', '');
  return Color(int.tryParse('FF$hex', radix: 16) ?? 0xFF6750A4);
}

String communityPostCategoryLabel(String category) => switch (category) {
  'pregunta' => 'Pregunta',
  'anuncio' => 'Anuncio',
  'guia' => 'Guía',
  _ => 'General',
};
