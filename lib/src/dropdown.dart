import 'package:flutter/material.dart';

/// A customizable, lightweight, and easy-to-use **dropdown widget**.
class FlutterEasyDropdown<T> extends StatefulWidget {
  /// Creates a new [FlutterEasyDropdown].
  const FlutterEasyDropdown({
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
  State<FlutterEasyDropdown<T>> createState() =>
      _FlutterEasySearchableDropdownState<T>();
}

class _FlutterEasySearchableDropdownState<T>
    extends State<FlutterEasyDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  T? _selectedItem;

  @override
  void initState() {
    _selectedItem = widget.selectedItem;
    super.initState();
  }

  @override
  void dispose() {
    _overlayEntry?.dispose();
    super.dispose();
  }

  void _openDropdown() {
    _overlayEntry = _createOverlay();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  OverlayEntry _createOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    final items = widget.items;

    return OverlayEntry(
      builder: (context) => Positioned(
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 4),
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 250),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Text(widget.itemLabel(item)),
                    onTap: () {
                      setState(() {
                        _selectedItem = item;
                      });
                      widget.onChanged(item);
                      _closeDropdown();
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: InkWell(
        onTap: () {
          if (_overlayEntry == null) {
            _openDropdown();
          } else {
            _closeDropdown();
          }
        },
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blueGrey),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedItem==null ? widget.hintText : widget.itemLabel(_selectedItem as T),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Row(
                children: [
                  if (widget.isClearable && _selectedItem != null)
                    IconButton(
                      icon: widget.clearIcon ?? const Icon(Icons.clear),
                      onPressed: () {
                        setState(() {
                          _selectedItem = null;
                        });
                        widget.onChanged(null);
                      },
                    ),
                  IconButton(
                    icon: widget.dropdownIcon ?? const Icon(Icons.arrow_drop_down),
                    onPressed: () {
                      if (_overlayEntry == null) {
                        _openDropdown();
                      } else {
                        _closeDropdown();
                      }
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

}
