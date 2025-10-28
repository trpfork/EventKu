import 'package:flutter/material.dart';
import '../widgets/event_list_tile.dart';

class CategoryPage extends StatelessWidget {
  final String categoryName;
  final List<dynamic> events;

  const CategoryPage({
    super.key,
    required this.categoryName,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: events.isEmpty
            ? const Center(
                child: Text(
                  "Tidak ada event di kategori ini.",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              )
            // Jika ada event, tampilkan sebagai ListView
            : ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  return EventListTile(
                    event: events[index],
                  );
                },
              ),
      ),
    );
  }
}