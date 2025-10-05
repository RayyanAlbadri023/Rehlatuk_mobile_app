import 'package:flutter/material.dart';
import 'cart.dart';
import 'create_plan.dart';

class Date extends StatefulWidget {
  final List<Map<String, String>> items;
  const Date({super.key, required this.items});

  @override
  State<Date> createState() => _DateState();
}

class _DateState extends State<Date> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Selected Places"),
        backgroundColor: const Color(0xFF16014A),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: widget.items.isEmpty
            ? const Center(child: Text("No places selected"))
            : ListView.builder(
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final place = widget.items[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 4,
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          place['path']!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(place['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
