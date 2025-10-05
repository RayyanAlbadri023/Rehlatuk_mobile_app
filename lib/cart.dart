import 'package:flutter/material.dart';
import 'package:gradpp/create_plan.dart';
import 'create_plan.dart';
import 'date.dart';

class Cart extends StatefulWidget {
  final List<Map<String, String>> items;
  final DateTime? startDate;
  final DateTime? endDate;

  const Cart({
    super.key,
    required this.items,
    this.startDate,
    this.endDate,
  });

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<Map<String, String>> get uniqueItems {
    final unique = <String, Map<String, String>>{};
    for (var item in widget.items) {
      unique[item['title']!] = item;
    }
    return unique.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF16014A);
    final filteredItems = uniqueItems;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        title: const Text('Cart', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () async {
              final newItems = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SelectDis(cartItems:  widget.items),
                ),
              );
              if (newItems != null && newItems is List<Map<String, String>>) {
                setState(() {
                  widget.items.clear();
                  widget.items.addAll(newItems);
                });
              }
            },
          ),
        ],
      ),
      body: filteredItems.isEmpty
          ? const Center(
              child: Text(
                "Your cart is empty",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final place = filteredItems[index];
                return Card(
                  color: Colors.white.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        place['path']!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      place['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          widget.items
                              .removeWhere((item) => item['title'] == place['title']);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text("${place['title']} removed from cart!"),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: filteredItems.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.startDate != null && widget.endDate != null)
                    Text(
                      "From: ${widget.startDate!.day}/${widget.startDate!.month}/${widget.startDate!.year}  "
                      "To: ${widget.endDate!.day}/${widget.endDate!.month}/${widget.endDate!.year}",
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: filteredItems.isEmpty
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Date(items: filteredItems),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: backgroundColor,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Confirm Trip",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
