import 'package:flutter/material.dart';
import '../services/api_service.dart';

class BookDetailsScreen extends StatelessWidget {
  final String id;
  const BookDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Book Details")),
      body: FutureBuilder<Map<String, dynamic>>(
        future: ApiService.getBookDetails(id),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snap.hasData || snap.data!.isEmpty) {
            return const Center(child: Text("No details"));
          }
          final book = snap.data!;
          final vol = book["volumeInfo"] ?? {};
          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                if (vol["imageLinks"] != null)
                  Center(
                    child: Image.network(
                      vol["imageLinks"]["thumbnail"],
                      height: 200,
                    ),
                  ),
                const SizedBox(height: 16),
                Text(vol["title"] ?? "", style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(vol["authors"]?.join(", ") ?? ""),
                const SizedBox(height: 16),
                Text(vol["description"] ?? "No description"),
              ],
            ),
          );
        },
      ),
    );
  }
}
