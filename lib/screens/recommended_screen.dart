import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'book_details_screen.dart';

class RecommendedScreen extends StatelessWidget {
  const RecommendedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService.getRecommendedBooks(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snap.hasData || snap.data!.isEmpty) {
          return const Center(child: Text("No recommendations"));
        }
        final books = snap.data!;
        return ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, i) {
            final book = books[i];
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
        );
      },
    );
  }
}
