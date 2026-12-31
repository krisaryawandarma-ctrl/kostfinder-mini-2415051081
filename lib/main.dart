import 'package:material_ui/material_ui.dart';

void main() => runApp(const KosFinderMini());

class KosItem {
  const KosItem({
    required this.name,
    required this.area,
    required this.monthlyPrice,
  });

  final String name;
  final String area;
  final int monthlyPrice;
}

class KosFinderMini extends StatelessWidget {
  const KosFinderMini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KosFinder Mini',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const KosListPage(),
    );
  }
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  final List<KosItem> _items = const [
    KosItem(name: 'Kos Melati', area: 'Singaraja', monthlyPrice: 750000),
    KosItem(name: 'Kos Kenanga', area: 'Sukasada', monthlyPrice: 650000),
    KosItem(name: 'Kos Cempaka', area: 'Singaraja', monthlyPrice: 850000),
    KosItem(name: 'Kos Anggrek', area: 'Buleleng', monthlyPrice: 700000),
    KosItem(name: 'Kos Mawar', area: 'Singaraja', monthlyPrice: 950000),
    KosItem(name: 'Kos Teratai', area: 'Sukasada', monthlyPrice: 600000),
  ];

  String _searchQuery = '';
  final Set<String> _favorites = <String>{};

  void _toggleFavorite(String kosName) {
    setState(() {
      if (_favorites.contains(kosName)) {
        _favorites.remove(kosName);
      } else {
        _favorites.add(kosName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    final filtered = _items
        .where((item) => item.name.toLowerCase().contains(normalizedQuery))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Cari nama kos',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('Kos tidak ditemukan'))
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        final isFav = _favorites.contains(item.name);

                        return Card(
                          child: ListTile(
                            title: Text(item.name),
                            subtitle: Text(
                              '${item.area} • Rp${item.monthlyPrice}/bulan',
                            ),
                            trailing: IconButton(
                              tooltip:
                                  isFav ? 'Hapus favorit' : 'Tambah favorit',
                              icon: Icon(
                                isFav
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFav ? Colors.red : null,
                              ),
                              onPressed: () => _toggleFavorite(item.name),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
