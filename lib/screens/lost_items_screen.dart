import 'package:flutter/material.dart';
import 'package:me_pdm/app_state.dart';
import 'package:me_pdm/widgets/item_card.dart';

class LostItemsScreen extends StatelessWidget {
  const LostItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final lostItems =
        appState.items.where((item) => item.status == 'Perdido').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Objetos perdidos',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: lostItems.isEmpty
            ? const Center(
                child: Text('Nenhum objeto perdido cadastrado.'),
              )
            : ListView.separated(
                itemCount: lostItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final item = lostItems[index];
                  return ItemCard(
                    item: item,
                    onTap: () {
                      Navigator.pushNamed(context, '/details', arguments: item);
                    },
                  );
                },
              ),
      ),
    );
  }
}