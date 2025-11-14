# 📦 Flutter Easy Searchable Dropdown

[![Pub Version](https://img.shields.io/pub/v/flutter_easy_searchable_dropdown.svg)](https://pub.dev/packages/flutter_easy_searchable_dropdown) [![License](https://img.shields.io/github/license/Baralpartha/flutter_easy_searchable_dropdown)](https://github.com/Baralpartha/flutter_easy_searchable_dropdown/blob/main/LICENSE)

A **customizable and lightweight searchable dropdown widget** for Flutter.
Easily add a dropdown with built-in search functionality and an optional clear button to your Flutter apps.

---

## ⚙️ How It Works

The `FlutterEasySearchableDropdown` widget provides a **single-selection dropdown** with:

* Searchable input field
* Clearable selection
* Fully customizable UI (text style, icons, hints)
* Smooth overlay dropdown list

Users can type in the search field to filter options dynamically.
Selecting an item updates the input and triggers the `onChanged` callback.

---

## 🎨 Features

* Lightweight and fast
* Fully customizable appearance (text style, border, icons)
* Searchable dropdown for quick selection
* Optional clear button to reset selection
* Smooth overlay animations
* Easy integration in any Flutter project

---

## 🚀 Installation

Add the package to your **pubspec.yaml** dependencies:

```yaml
dependencies:
  flutter_easy_searchable_dropdown: ^0.1.10
```

Then run:

```bash
flutter pub get
```

---

## How to Use

There are 2 types of Dropdowns
1. Standard Dropdown
2. Searchable Dropdown

### Standard Dropdown Usage
```flutter
FlutterEasyStandardDropdown<String>(
    items: items,
    selectedItem: 'item1',
    itemLabel: (item) => item,
    onChanged: (value) => setState(() => selected = value),
    hintText: 'Choose an item',
)
```

<img width="586" height="172" src="https://github.com/user-attachments/assets/76d4b0ac-dcb1-4b10-ba07-72ee94e94a50"  alt=""/>

### Searchable Dropdown Usage
```flutter
FlutterEasySearchableDropdown<String>(
    items: items,
    selectedItem: 'item1',
    itemLabel: (item) => item,
    onChanged: (value) => setState(() => selected = value),
    hintText: 'Choose an item',
)
```

<img width="586" height="172" alt="" src="https://github.com/user-attachments/assets/88a879e7-eea9-4296-a0f7-bc63483389e7" />

---

## 📞 Contact & Support

**Maintained by [Partha Baral](https://partha.shohozbuy.com).**

For questions, feature requests, or support, please reach out via the website.
You can also view the source code, report issues, or contribute on GitHub:

**[GitHub Repository](https://github.com/Baralpartha/flutter_easy_searchable_dropdown)**
