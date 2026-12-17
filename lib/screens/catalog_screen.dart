import 'package:flutter/material.dart';

import '../models/catalog_item.dart';
import '../widgets/theme_toggle_button.dart';

class CatalogScreen extends StatefulWidget {
  final ValueChanged<Brightness> onToggleTheme;

  const CatalogScreen({super.key, required this.onToggleTheme});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool _showGrid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: _showGrid ? 'Show list' : 'Show grid',
            onPressed: () => setState(() => _showGrid = !_showGrid),
            icon: Icon(_showGrid ? Icons.view_list : Icons.grid_view),
          ),
          ThemeToggleButton(onToggleTheme: widget.onToggleTheme),
        ],
      ),
      body: SafeArea(child: _showGrid ? _buildGrid() : _buildList()),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: sampleItems.length,
      itemBuilder: (context, index) {
        final item = sampleItems[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Icon(item.icon)),
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            trailing: Text('${item.price.toStringAsFixed(2)} SAR'),
          ),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.extent(
      maxCrossAxisExtent: 220,
      padding: const EdgeInsets.all(8),
      children: sampleItems.map((item) => CatalogGridCard(item: item)).toList(),
    );
  }
}

class CatalogGridCard extends StatelessWidget {
  final CatalogItem item;

  const CatalogGridCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // Expanded lets the icon take only the space left after the texts,
            // so the card does not overflow when the grid cells are small.
            Expanded(
              child: FittedBox(child: Icon(item.icon, color: colors.primary)),
            ),
            Text(item.title, style: text.bodyLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(item.subtitle, style: text.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text('${item.price.toStringAsFixed(2)} SAR', style: text.bodyMedium, maxLines: 1),
          ],
        ),
      ),
    );
  }
}
