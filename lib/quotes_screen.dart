import 'package:flutter/material.dart';
import 'package:mood_quotes/models/quote.dart';
import 'package:mood_quotes/widgets/quote_card.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();

  final List<Quote> myQuotes = [
    Quote(text: "Код — це поезія", author: "Невідомий"),
    Quote(text: "Все працює, поки не чіпаєш", author: "Програміст"),
    Quote(text: "Flutter — це круто", author: "Ти"),
  ];

  void _showAddQuoteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Додати нову цитату"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              TextField(
                controller: _textController, // Прив'язуємо наш контролер
                decoration: const InputDecoration(
                  labelText: "Введіть текст",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _authorController, // Прив'язуємо наш контролер
                decoration: const InputDecoration(
                  labelText: "Введіть автора",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // 2. Додаємо в список
                setState(() {
                  if (_textController.text.isNotEmpty &&
                      _authorController.text.isNotEmpty) {
                    myQuotes.add(
                      Quote(
                        text: _textController.text,
                        author: _authorController.text,
                      ),
                    );
                  }
                });
                _textController.clear();
                _authorController.clear(); // Очищаємо поле
                Navigator.pop(context); // Закриваємо вікно
              },
              child: const Text("Додати"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _authorController.dispose(); // Звільняємо ресурси
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Quotes")),
      body: myQuotes.isEmpty
          ? const Center(child: Text("Цитат поки немає. Додайте першу!"))
          : ListView.builder(
              itemCount: myQuotes.length,
              itemBuilder: (context, index) {
                return QuoteCard(
                  quote: myQuotes[index],
                  onDelete: () {
                    setState(() {
                      myQuotes.removeAt(index);
                    });
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddQuoteDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
