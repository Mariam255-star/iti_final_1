import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'book_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final searchController = TextEditingController();
  List<dynamic> results = [];
  bool loading = false;

  Future<void> doSearch() async {
    setState(() => loading = true);
    final books = await ApiService.searchBooks(searchController.text);
    if (!mounted) return;
    setState(() {
      results = books;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(hintText: "Search books"),
                ),
              ),
              IconButton(onPressed: doSearch, icon: const Icon(Icons.search))
            ],
          ),
          const SizedBox(height: 16),
          if (loading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, i) {
                final book = results[i];
                final vol = book["volumeInfo"];
                return ListTile(
                  leading: vol["imageLinks"] != null
                      ? Image.network(vol["imageLinks"]["thumbnail"], width: 40)
                      : const Icon(Icons.book),
                  title: Text(vol["title"] ?? "No title"),
                  subtitle: Text(vol["authors"]?.join(", ") ?? ""),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookDetailsScreen(id: book["id"]),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
