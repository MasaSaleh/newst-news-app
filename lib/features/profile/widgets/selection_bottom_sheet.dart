import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_colors.dart';

class SelectionItem {
  final String value;
  final String label;
  final String? leading;

  const SelectionItem({required this.value, required this.label, this.leading});
}

class SelectionBottomSheet extends StatefulWidget {
  final String title;
  final List<SelectionItem> items;
  final String selectedValue;

  const SelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.selectedValue,
  });

  static Future<String?> show(
    BuildContext context, {
    required String title,
    required List<SelectionItem> items,
    required String selectedValue,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.onBoardingBackground,
      builder: (context) => SelectionBottomSheet(
        title: title,
        items: items,
        selectedValue: selectedValue,
      ),
    );
  }

  @override
  State<SelectionBottomSheet> createState() => _SelectionBottomSheetState();
}

class _SelectionBottomSheetState extends State<SelectionBottomSheet> {
  late String _selected = widget.selectedValue;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.items
        .where((item) => item.label.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: context.tr('Search'),
                hintStyle: const TextStyle(fontSize: 14, color: Color(0xFFA0A0A0)),
                suffixIcon: const Icon(Icons.search, color: Color(0xFFA0A0A0)),
                fillColor: const Color(0xFFFFFCFC),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  final isSelected = item.value == _selected;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    onTap: () => setState(() => _selected = item.value),
                    leading: item.leading == null
                        ? null
                        : Text(item.leading!, style: const TextStyle(fontSize: 24)),
                    title: Text(
                      item.label,
                      style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
                    ),
                    trailing: Icon(
                      isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: isSelected ? AppColors.primary : const Color(0xFFD3D3D3),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, _selected),
              child: Text(context.tr('Save')),
            ),
          ],
        ),
      ),
    );
  }
}
