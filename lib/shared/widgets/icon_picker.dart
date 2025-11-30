import 'package:flutter/material.dart';

class IconPicker extends StatefulWidget {
  final IconData selectedIcon;
  final ValueChanged<IconData> onIconChanged;
  final List<IconData>? customIcons;

  const IconPicker({
    super.key,
    required this.selectedIcon,
    required this.onIconChanged,
    this.customIcons,
  });

  @override
  IconPickerState createState() => IconPickerState();
}

class IconPickerState extends State<IconPicker> {
  late IconData _currentIcon;

  late final List<IconData> _icons;

  @override
  void initState() {
    super.initState();
    _currentIcon = widget.selectedIcon;
    _icons = widget.customIcons ?? [
      Icons.shopping_cart, Icons.fastfood, Icons.local_gas_station, Icons.train,
      Icons.house, Icons.receipt, Icons.attach_money, Icons.work,
      Icons.favorite, Icons.star, Icons.build, Icons.phone_android,
      Icons.book, Icons.movie, Icons.music_note, Icons.lightbulb,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Icon', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        SizedBox(
          height: 200,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 6,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: _icons.length,
            itemBuilder: (context, index) {
              final icon = _icons[index];
              return InkWell(
                onTap: () {
                  setState(() {
                    _currentIcon = icon;
                  });
                  widget.onIconChanged(icon);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: _currentIcon == icon
                        ? Theme.of(context).colorScheme.primary.withAlpha((255 * 0.2).round())
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _currentIcon == icon
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.withAlpha((255 * 0.5).round()),
                    ),
                  ),
                  child: Icon(icon,
                      color: _currentIcon == icon
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey[700]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}