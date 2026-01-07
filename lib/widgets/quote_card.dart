import 'package:flutter/material.dart';
import 'package:mood_quotes/models/quote.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({required this.quote, required this.onDelete, super.key});

  final Quote quote;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
            margin: EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(quote.text),
              subtitle: Text(quote.author),
              leading: Icon(Icons.format_quote),
              trailing: IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, color: Colors.redAccent),
              ),
              onTap: () {
                debugPrint("Pressed on quote ${quote.text}");
              },
            ),
          );
  }
}