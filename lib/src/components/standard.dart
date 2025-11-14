part of 'package:flutter_easy_searchable_dropdown/src/dropdown_field.dart';

/// Creates a Standard Dropdown Widget that dropdown non-searchable
class FlutterEasyDropdownState<T>
    extends State<FlutterEasyStandardDropdown<T>> {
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