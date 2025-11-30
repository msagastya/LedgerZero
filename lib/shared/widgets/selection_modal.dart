import 'package:flutter/material.dart';

class SelectionModal<T> extends StatelessWidget {
  final String title;
  final List<T> items;
  final String Function(T item) displayItem;
  final void Function(T item) onItemSelected;

  const SelectionModal({
    super.key,
    required this.title,
    required this.items,
    required this.displayItem,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(displayItem(item)),
                    onTap: () {
                      onItemSelected(item);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

void showSelectionModal<T>({
  required BuildContext context,
  required String title,
  required List<T> items,
  required String Function(T item) displayItem,
  required void Function(T item) onItemSelected,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => SelectionModal<T>(
      title: title,
      items: items,
      displayItem: displayItem,
      onItemSelected: onItemSelected,
    ),
  );
}
