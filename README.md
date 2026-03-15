# Instagram Clone - Elite Feed & Pinch-to-Zoom

A premium, high-fidelity Instagram Clone feed implementation built with Flutter, focusing on "elite" gesture responsiveness, modular Clean Architecture, and a polished, state-of-the-art UI.

## 🚀 Key Features

- **Extreme Pinch-to-Zoom (8.5x Sensitivity)**: 
  - Custom-engineered zoom interaction using a specialized `_TwoFingerScaleRecognizer`.
  - Aggressive gesture arena winning ensures zero conflict with vertical or horizontal scrolling.
  - Heavy haptic feedback upon zoom initiation for a premium tactile feel.
  - Smooth snap-back animations with focal-point-anchored scaling.
- **Isolated Suggested Users Module**: 
  - Standalone `SuggestedUsersRemoteDataSource` for architectural purity.
  - Decoupled from the main feed data for better maintainability and scalability.
- **Infinite Scrolling & Shimmer**: 
  - Proactive pagination using a BLoC-driven event system.
  - Pixel-perfect skeleton screens (shimmer) that match the post layout 1:1.
- **Advanced UI Interactions**: 
  - **Like/Unlike**: Instant toggle with heart animation overlay and haptics.
  - **Save/Unsave**: State-persistent toggle using `Iconsax.archive_11` for a modern aesthetic.
  - **Audio & Verified Badges**: Authentic-looking UI elements including verified user checks and audio track labels.
- **Media Carousel**: Support for multi-image posts with smooth swiping and synchronized zoom interaction.

## 🧠 State Management: Flutter BLoC

This project utilizes **Flutter BLoC (Business Logic Component)** to manage application state with high precision.

### Why BLoC for this Clone?
- **Global Synergy**: Ensuring that a "Like" in the feed persists correctly across state changes and pagination.
- **Performance**: High-frequency gesture updates (like pinching) are decoupled from heavy UI rebuilds.
- **Testability**: Business logic is separated into pure events and states, following industry-best standards.

## 🏗️ Architecture: Pure Clean Architecture

The project is strictly organized into layers to ensure maximum separation of concerns:

- **Presentation Layer**: 
  - BLoC for state logic.
  - Modular Widgets (Post, Story, Suggested).
  - Premium Design System (`AppColors`, `AppDimensions`).
- **Domain Layer**: 
  - Domain Entities (Post, Story, SuggestedUser).
  - Dedicated Use Cases (e.g., `GetSuggestedUsers`, `GetPosts`).
- **Data Layer**: 
  - Isolated Data Sources (Post, Story, SuggestedUsers).
  - Repository Implementations for seamless data flow.

## 🛠️ How to Build & Run

### Prerequisites
- Flutter SDK (tested on ^3.10.x and newer)
- Android/iOS emulator or physical device.

### Setup
1.  **Get Dependencies**:
    ```bash
    flutter pub get
    ```
2.  **Run with Auto-Fix (Recommended)**:
    ```bash
    flutter run
    ```

---
*Developed with a commitment to pixel perfection and elite user experience.*
