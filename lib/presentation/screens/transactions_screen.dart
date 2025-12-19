import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class TransactionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final trxs = context.watch<AppProvider>().transactions;
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFD80000), title: const Text("المعاملات السابقة")),
      body: trxs.isEmpty
          ? const Center(child: Text("لا توجد معاملات سابقة"))
          : ListView.builder(
        itemCount: trxs.length,
        itemBuilder: (c, i) {
          final t = trxs[i];
          bool isSent = t['type'] == "Sent";
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: isSent ? Colors.red[50] : Colors.green[50],
              child: Icon(isSent ? Icons.upload : Icons.download, color: isSent ? Colors.red : Colors.green),
            ),
            title: Text(t['otherPartyName'] ?? "Unknown"),
            subtitle: Text(t['date'] ?? ""),
            trailing: Text("${t['amount']} SDG", style: const TextStyle(fontWeight: FontWeight.bold)),
          );
        },
      ),
    );
  }
}