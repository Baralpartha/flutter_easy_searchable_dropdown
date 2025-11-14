library;

import 'package:flutter/material.dart';

part 'components/searchable.dart';
part 'components/standard.dart';

/// A customizable, lightweight, and easy-to-use **searchable dropdown widget**.
class FlutterEasySearchableDropdown<T> extends StatefulWidget {
  /// Creates a new [FlutterEasySearchableDropdown].
  const FlutterEasySearchableDropdown({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.selectedItem,
    this.hintText = "Select an option",
    this.isClearable = true,
    this.textStyle,
    this.dropdownIcon,
    this.clearIcon,
  });

  /// The list of items to display in the dropdown.
  final List<T> items;

  /// Selected Item from List
  final T? selectedItem;

  /// Converts each item into a displayable string.
  final String Function(T) itemLabel;

  /// Called when an item is selected or cleared.
  final ValueChanged<T?> onChanged;

  /// Placeholder text when nothing is selected.
  final String hintText;

  /// Whether clearing the selected value is allowed.
  final bool isClearable;

  /// The text style for the input field.
  final TextStyle? textStyle;

  /// The icon displayed for opening the dropdown.
  final Widget? dropdownIcon;

  /// The icon used to clear the selection.
  final Widget? clearIcon;

  @override
  State<FlutterEasySearchableDropdown<T>> createState() => FlutterEasySearchableDropdownState<T>();
}


/// A customizable, lightweight, and easy-to-use **non-searchable dropdown widget**.
class FlutterEasyStandardDropdown<T> extends StatefulWidget {

  /// Creates a new [FlutterEasySearchableDropdown]. with standard dropdown
  const FlutterEasyStandardDropdown({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.selectedItem,
    this.hintText = "Select an option",
    this.isClearable = true,
    this.textStyle,
    this.dropdownIcon,
    this.clearIcon,
  });

  /// The list of items to display in the dropdown.
  final List<T> items;

  /// Selected Item from List
  final T? selectedItem;

  /// Converts each item into a displayable string.
  final String Function(T) itemLabel;

  /// Called when an item is selected or cleared.
  final ValueChanged<T?> onChanged;

  /// Placeholder text when nothing is selected.
  final String hintText;

  /// Whether clearing the selected value is allowed.
  final bool isClearable;

  /// The text style for the input field.
  final TextStyle? textStyle;

  /// The icon displayed for opening the dropdown.
  final Widget? dropdownIcon;

  /// The icon used to clear the selection.
  final Widget? clearIcon;

  @override
  State<FlutterEasyStandardDropdown<T>> createState() => FlutterEasyDropdownState<T>();
}
