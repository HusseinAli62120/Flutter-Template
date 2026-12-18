import 'package:flutter/material.dart';

class ExpandableSearchBar extends StatelessWidget {
  // Values
  final bool isExpanded;
  final TextEditingController searchController;

  // Actions
  final VoidCallback onClick;
  final VoidCallback onCancel;

  // Colors (Make sure to change the defaults used below to theme colors)
  final Color? borderColor;
  final Color? iconColor;
  final Color? textColor;
  final Color? hintTextColor;
  final Color? bgColor;

  const ExpandableSearchBar({
    super.key,
    required this.isExpanded,
    required this.searchController,
    required this.onClick,
    required this.onCancel,
    this.bgColor,
    this.borderColor,
    this.iconColor,
    this.textColor,
    this.hintTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: isExpanded ? 250.0 : 48.0,
        height: 40.0,
        // Change red to theme colors
        decoration: BoxDecoration(
          color: isExpanded ? bgColor : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: isExpanded
              ? Border.all(width: 2, color: borderColor ?? Colors.black)
              : Border.all(width: 0, color: Colors.transparent),
        ),
        child: Row(
          children: [
            if (isExpanded)
              Expanded(
                child: TextField(
                  controller: searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                      color: hintTextColor ?? Colors.black54,
                    ),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                  style: TextStyle(color: textColor ?? Colors.black),
                  onSubmitted: (query) {
                    print('Searching: $query');
                  },
                ),
              ),
            IconButton(
              icon: Icon(
                isExpanded ? Icons.close : Icons.search,
                color: iconColor ?? Colors.black,
              ),
              onPressed: () {
                if (isExpanded) {
                  onCancel();
                } else {
                  onClick();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
