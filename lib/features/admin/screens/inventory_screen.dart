import 'package:flutter/material.dart';
import '../providers/inventory_provider.dart';
import '../widgets/inventory_table.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final InventoryProvider _inventoryProvider = InventoryProvider();

  @override
  void initState() {
    super.initState();
    _inventoryProvider.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('식자재 재고 수불대')),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('실시간 원자재 보유 현황', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Expanded(
                child: Card(
                  child: InventoryTable(
                    items: _inventoryProvider.items,
                    onAdjust: (id, amount) => _inventoryProvider.updateStock(id, amount),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}