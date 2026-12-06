# SwiftUI Playground

A hands-on learning project for SwiftUI fundamentals. This app demonstrates core SwiftUI concepts through interactive demo screens, designed for developers new to SwiftUI.

## What's Inside

- **State Demo**: Learn `@State` with a counter app. Increment, decrement, and reset values with buttons.
- **Binding Demo**: Understand `@Binding` through a parent-child component pattern. A parent view passes state to child views, which can read and modify it.
- **Home Screen**: A navigable list that serves as an entry point to each demo.

## Getting Started

### Prerequisites

- Xcode 15.0 or later
- iOS 26.5 or later (simulator or device)
- Swift 5.0

### Build & Run

```bash
cd SwiftUI_CodingPractice

# Build for iPhone 17 Pro simulator
xcodebuild -scheme SwiftUI_CodingPractice \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build

# Run all tests
xcodebuild -scheme SwiftUI_CodingPractice \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test

# Run only unit tests
xcodebuild -scheme SwiftUI_CodingPractice \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  test -only-testing:SwiftUI_CodingPracticeTests

# Run only UI tests
xcodebuild -scheme SwiftUI_CodingPractice \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  test -only-testing:SwiftUI_CodingPracticeUITests
```

Or open `SwiftUI_CodingPractice/SwiftUI_CodingPractice.xcodeproj` in Xcode and run the scheme.

## Project Structure

```
SwiftUI_CodingPractice/
├── SwiftUI_CodingPractice/
│   ├── StateDemo/              # @State property wrapper demo
│   │   ├── Demo_@State.swift   # Counter view with @State
│   │   └── Counter.swift       # Counter logic (testable)
│   ├── BindingDemo/            # @Binding property wrapper demo
│   │   └── Demo_@Binding.swift # Parent-child binding example
│   ├── HomeScreen/             # App entry point
│   │   └── HomeView.swift      # Navigable list of demos
│   ├── SwiftUI_CodingPracticeApp.swift  # App root
│   └── Assets.xcassets/        # App icon, colors
├── SwiftUI_CodingPracticeTests/
│   └── SwiftUI_CodingPracticeTests.swift  # Unit tests for Counter
└── SwiftUI_CodingPracticeUITests/
    ├── SwiftUI_CodingPracticeUITests.swift  # UI tests for State Demo
    └── SwiftUI_CodingPracticeUITestsLaunchTests.swift  # Launch tests
```

## Learning Concepts

### @State
- Owns a value that the view reads and can change
- Declared as `private` (not shared with other views)
- Use when one view needs to manage its own state

**Example:** Counter keeps track of a number that only it modifies.

### @Binding
- A two-way reference to a value owned by another view
- Declared with `$` prefix when passed to child views
- Use when a child view needs to read and change a parent's state

**Example:** BindingToggleCard and BindingVolumeSlider are children that modify the parent's `isOn` and `volume` values.

### some View vs any View
- `some View`: Opaque return type. Compiler knows the exact type at compile time. Preferred for performance.
- `any View`: Existential type. Type is not known until runtime. Use when you need true polymorphism.

This app uses `some View` in `@ViewBuilder` destinations for efficiency.

### @ViewBuilder
- A result builder that lets you compose multiple views into a single return value
- Each case in a switch can return a different view type
- Cleaner than using `AnyView` wrappers

**Example:** Demo enum's `destination` property uses `@ViewBuilder` to return different views per case.

## Tests

The project includes two types of tests:

**Unit Tests** (`SwiftUI_CodingPracticeTests`):
- Test `Counter` logic directly (increment, decrement, reset, canReset state)
- 14 test cases covering normal operations and edge cases

**UI Tests** (`SwiftUI_CodingPracticeUITests`):
- Test the State Demo screen end-to-end
- Verify button taps update the displayed count
- 9 test cases including launch performance

Run tests often as you add new demos to catch regressions early.

## Adding a New Demo

1. Create a new folder: `<Topic>Demo/` (e.g., `EnvironmentDemo/`)
2. Add your demo view file(s) with author header:
   ```swift
   //
   //  Demo_@Environment.swift
   //  SwiftUI_CodingPractice
   //
   //  Created by Nitin on DD/MM/YY.
   //
   ```
3. Add a new case to the `Demo` enum in `HomeScreen/HomeView.swift`:
   ```swift
   case environment
   ```
4. Add the case title and destination:
   ```swift
   case .environment: "Environment Demo"
   // ...
   case .environment: EnvironmentDemoView()
   ```
5. Write tests in the existing test targets if needed.

## Resources

- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [SwiftUI by Example](https://www.hackingwithswift.com/quick-start/swiftui)

## Author

Created by Nitin

## License

This project is for learning purposes.
