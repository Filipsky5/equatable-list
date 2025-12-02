# ListReloader

A SwiftUI demo app that demonstrates the performance difference between using `Equatable` vs only `Identifiable` for data models in List/LazyVStack views.

## Purpose

This app helps visualize how SwiftUI optimizes view re-rendering when data models conform to `Equatable`. The key insight is:

- **Identifiable** tells SwiftUI "this is the same item" (identity)
- **Equatable** tells SwiftUI "this item's content hasn't changed" (equality)

When a model conforms to `Equatable`, SwiftUI can skip re-rendering rows whose content hasn't changed, even when the parent view updates.

## Features

- **Two tabs** for side-by-side comparison:
  - 🟢 **Equatable Tab**: Uses `LazyVStack` with `.equatable()` modifier
  - 🟠 **Identifiable Tab**: Uses `List` without Equatable optimization

- **Control buttons**:
  - `Change 3rd` - Changes the 3rd item (always visible for easy observation)
  - `Change 1` - Changes a random item
  - `Change 20` - Changes 20 random items
  - `Reset` - Regenerates all items

- **Debugging**:
  - Row render counter displayed in the UI
  - `Self._printChanges()` logs to Xcode console

## Configuration

Edit `Const.swift` to change the number of items:

```swift
enum Const {
    static let itemCount = 100  // Change this value
}
```

## Architecture

```
ListReloader/
├── Models/
│   ├── EquatableItem.swift      # Identifiable + Equatable
│   └── IdentifiableOnlyItem.swift # Identifiable only
├── ViewModels/
│   ├── EquatableListViewModel.swift
│   ├── IdentifiableListViewModel.swift
│   └── RenderCounter.swift      # Thread-safe counter
├── Views/
│   ├── EquatableListView.swift  # LazyVStack + .equatable()
│   ├── IdentifiableListView.swift # List
│   ├── EquatableRowView.swift   # Conforms to Equatable
│   └── IdentifiableRowView.swift
└── Const.swift                  # Configuration
```

## Expected Results

When pressing "Change 3rd" or "Change 1":
- **Equatable tab**: Only the changed row should re-render
- **Identifiable tab**: Multiple visible rows may re-render

## Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+

