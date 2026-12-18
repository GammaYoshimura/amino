import 'package:flutter/material.dart';
import 'auth_api.dart';
import 'theme.dart';

dynamic value(Map<String, dynamic> item, String key) =>
    item[key] ?? item[key[0].toUpperCase() + key.substring(1)];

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

  Future<void> create() async {
    final name = TextEditingController();
    final slug = TextEditingController();
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Crear comunidad'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            TextField(
              controller: slug,
              decoration: const InputDecoration(labelText: 'Dirección'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Crear'),
          ),
        ],
      ),
    );
    if (approved != true) return;
    try {
      await widget.api.createCommunity(name.text, slug.text);
      await refresh();
    } on AuthException catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Mis comunidades'),
      actions: [
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DiscoverPage(api: widget.api)),
          ),
          tooltip: 'Explorar',
          icon: const Icon(Icons.explore_outlined),
        ),
        IconButton(
          onPressed: widget.logout,
          tooltip: 'Cerrar sesión',
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: create,
      icon: const Icon(Icons.add),
      label: const Text('Crear'),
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
          Text(
            'Hola, ' + (widget.identity['Email'] as String? ?? ''),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: Spacing.medium),
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            ListTile(
              title: Text(error!),
              trailing: IconButton(
                onPressed: refresh,
                icon: const Icon(Icons.refresh),
              ),
            ),
          if (!loading && communities.isEmpty && error == null)
            const Padding(
              padding: EdgeInsets.all(Spacing.large),
              child: Text(
                'Todavía no tienes comunidades. Crea una para empezar.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final item in communities)
            if (item is Map<String, dynamic>)
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.people)),
                  title: Text(value(item, 'name') as String? ?? 'Comunidad'),
                  subtitle: Text(
                    'amino/' + (value(item, 'slug') as String? ?? ''),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          FeedPage(api: widget.api, community: item),
                    ),
                  ),
                ),
              ),
        ],
      ),
    ),
  );
}

class FeedPage extends StatefulWidget {
  const FeedPage({super.key, required this.api, required this.community});
  final AuthApi api;
  final Map<String, dynamic> community;
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  List<dynamic> posts = [];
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
      final result = await widget.api.feed(communityId);
      if (mounted)
        setState(() {
          posts = result;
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

  Future<void> publish() async {
    final title = TextEditingController();
    final body = TextEditingController();
    final approved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva publicación'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Título'),
            ),
            TextField(
              controller: body,
              minLines: 3,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: '¿Qué quieres compartir?',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Publicar'),
          ),
        ],
      ),
    );
    if (approved != true) return;
    try {
      await widget.api.publish(communityId, title.text, body.text);
      await refresh();
    } on AuthException catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  Future<void> showComments(Map<String, dynamic> post) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CommentsPage(api: widget.api, post: post),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(value(widget.community, 'name') as String? ?? 'Comunidad'),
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
          if (loading) const LinearProgressIndicator(),
          if (error != null)
            ListTile(
              title: Text(error!),
              trailing: IconButton(
                onPressed: refresh,
                icon: const Icon(Icons.refresh),
              ),
            ),
          if (!loading && posts.isEmpty && error == null)
            const Padding(
              padding: EdgeInsets.all(Spacing.large),
              child: Text(
                'El feed está vacío. Sé el primero en publicar.',
                textAlign: TextAlign.center,
              ),
            ),
          for (final post in posts)
            if (post is Map<String, dynamic>)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.medium),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        value(post, 'title') as String? ?? '',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: Spacing.small),
                      Text(value(post, 'body') as String? ?? ''),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              value(post, 'author') as String? ?? '',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => showComments(post),
                            icon: const Icon(Icons.chat_bubble_outline),
                            label: const Text('Comentarios'),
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

class CommentsPage extends StatefulWidget {
  const CommentsPage({super.key, required this.api, required this.post});
  final AuthApi api;
  final Map<String, dynamic> post;
  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  List<dynamic> comments = [];
  final body = TextEditingController();
  String? error;
  bool loading = true;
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
    if (body.text.trim().isEmpty) return;
    try {
      await widget.api.comment(postId, body.text);
      body.clear();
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
          Text(
            error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        Expanded(
          child: ListView(
            children: [
              for (final item in comments)
                if (item is Map<String, dynamic>)
                  ListTile(
                    title: Text(value(item, 'author') as String? ?? ''),
                    subtitle: Text(value(item, 'body') as String? ?? ''),
                  ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(Spacing.medium),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: body,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un comentario',
                    ),
                  ),
                ),
                IconButton(onPressed: send, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key, required this.api});
  final AuthApi api;
  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final query = TextEditingController();
  List<dynamic> results = [];
  String? error;
  bool loading = false;

  Future<void> search() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final found = await widget.api.discover(query.text);
      if (mounted)
        setState(() {
          results = found;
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

  Future<void> join(Map<String, dynamic> item) async {
    try {
      await widget.api.joinCommunity(value(item, 'id') as String);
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
    }
  }

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Explorar comunidades')),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(Spacing.medium),
          child: TextField(
            controller: query,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => search(),
            decoration: InputDecoration(
              labelText: 'Buscar comunidades',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: search,
                icon: const Icon(Icons.arrow_forward),
              ),
            ),
          ),
        ),
        if (loading) const LinearProgressIndicator(),
        if (error != null)
          Text(
            error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        Expanded(
          child: ListView(
            children: [
              for (final item in results)
                if (item is Map<String, dynamic>)
                  ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.people_outline),
                    ),
                    title: Text(value(item, 'name') as String? ?? ''),
                    subtitle: Text(
                      (value(item, 'members') ?? 0).toString() +
                          ' miembros · amino/' +
                          (value(item, 'slug') ?? '').toString(),
                    ),
                    trailing: FilledButton(
                      onPressed: () => join(item),
                      child: const Text('Unirme'),
                    ),
                  ),
            ],
          ),
        ),
      ],
    ),
  );
}
