import 'package:flutter/material.dart';

class InventoryTable extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final Function(String, int) onAdjust;

  const InventoryTable({super.key, required this.items, required this.onAdjust});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('품목명')),
          DataColumn(label: Text('수량')),
          DataColumn(label: Text('상태')),
          DataColumn(label: Text('조정')),
        ],
        rows: items.map((item) {
          final isAlert = item['status'] == '부족';
          return DataRow(cells: [
            DataCell(Text(item['name'])),
            DataCell(Text('${item['stock']}')),
            DataCell(Text(
              item['status'],
              style: TextStyle(color: isAlert ? Colors.red : Colors.green, fontWeight: FontWeight.bold),
            )),
            DataCell(Row(
              children: [
                IconButton(icon: const Icon(Icons.add_circle_outline, color: Colors.blue), onPressed: () => onAdjust(item['id'], 5)),
                IconButton(icon: const Icon(Icons.remove_circle_outline, color: Colors.red), onPressed: () => onAdjust(item['id'], -5)),
              ],
            )),
          ]);
        }).toList(),
      ),
    );
  }
}