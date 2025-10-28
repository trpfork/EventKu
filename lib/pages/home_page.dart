import 'dart:convert'; // Untuk json.decode
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/event_card.dart';
import '../pages/category_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List _events = [];

  // FUNGSI UNTUK MEMUAT DATA DARI JSON
  Future<void> loadEvents() async {
    final String response = await rootBundle.loadString('assets/events.json');
    final data = await json.decode(response);
    
    setState(() {
      _events = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bagian Judul Sapaan
                const Text(
                  "Halo,",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Cari event terbaik di sekitarmu",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 24),

                // Bagian Search Bar
                _buildSearchBar(),
                const SizedBox(height: 24),

                // Bagian Kategori
                _buildCategories(),
                const SizedBox(height: 24),

                // Bagian Judul "Event Akan Datang"
                const Text(
                  "Event Akan Datang",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                _buildUpcomingEventsList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Cari event...",
          hintStyle: TextStyle(color: Colors.white54),
          prefixIcon: Icon(Icons.search, color: Colors.white54),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = ["Musik", "Workshop", "Olahraga", "Pameran"];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          
          return InkWell(
            borderRadius: BorderRadius.circular(20), 
            onTap: () {

              final filteredEvents = _events
                  .where((event) => event['category'] == category)
                  .toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryPage(
                    categoryName: category,
                    events: filteredEvents, // Kirim data yang sudah difilter
                  ),
                ),
              );
             
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              child: Chip(
                label: Text(category),
                backgroundColor: Theme.of(context).cardColor,
                labelStyle: const TextStyle(color: Colors.white),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildUpcomingEventsList() {
    // Jika data masih dimuat, tampilkan loading spinner
    if (_events.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Jika data sudah ada, tampilkan ListView
    return SizedBox(
      height: 250, 
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _events.length, 
        itemBuilder: (context, index) {
          return EventCard(
            event: _events[index], 
          );
        },
      ),
    );
  }
}