# FocusFlow

FocusFlow is a clean and modern Flutter task management app built to help users stay organized, manage priorities, and keep daily work moving. It includes task creation, category management, progress tracking, local persistence, and theme support in a mobile-first experience.

## Preview

![FocusFlow app preview](assets/readme/focusflow-preview.png)

## Features

- Splash screen and polished multi-screen onboarding flow
- Home dashboard with task statistics and daily progress overview
- Create, edit, complete, and delete tasks
- Priority-based task management
- Due date selection for task planning
- Built-in and custom task categories
- Category-based task filtering
- Local offline storage with Hive
- State management with `flutter_bloc`
- Dependency injection with `get_it`
- Light and dark theme support
- Placeholder screen for future AI assistant integration

## Tech Stack

- Flutter
- Dart
- `flutter_bloc`
- Hive / `hive_flutter`
- `get_it`
- `intl`
- `flutter_slidable`

## Project Structure

```text
lib/
├── core/           # Routing, theme, constants, dependency injection
├── data/           # Models, local data sources, repository implementations
├── domain/         # Entities, repositories, use cases
└── presentation/   # Pages, cubits, widgets
```

## Getting Started

### Prerequisites

- Flutter SDK installed
- Dart SDK installed
- Android Studio, VS Code, or another Flutter-ready IDE
- A device emulator or physical device

### Installation

```bash
git clone <your-repository-url>
cd focusflow
flutter pub get
flutter run
```

## Available Screens

- Splash Screen
- Home Screen
- Add Task Screen
- Categories Screen
- Manage Category Screen
- Settings Screen
- AI Assistant Screen (coming soon)

## Architecture

This project follows a layered structure inspired by clean architecture:

- `presentation` handles UI and state management
- `domain` contains business entities and use cases
- `data` manages local persistence and repository implementations
- `core` holds shared app configuration such as routing, themes, and dependency injection

## Storage

FocusFlow stores data locally using Hive boxes:

- `tasks`
- `categories`

This makes the app fast, offline-friendly, and simple to run without a backend.

## Roadmap

- AI-powered productivity assistant
- Notifications and reminders
- Cloud backup and sync
- Improved analytics and insights
- Expanded settings and personalization

## Why This Project Stands Out

FocusFlow is more than a basic to-do list UI. It demonstrates:

- Practical Flutter app architecture
- Reusable widget composition
- Local-first data persistence
- Scalable state management patterns
- A design-focused mobile app experience

## Contributing

Contributions, ideas, and improvements are welcome. Feel free to fork the project, open an issue, or submit a pull request.

## License

This project is available under the MIT License. You can add a `LICENSE` file if you want to publish it publicly with an explicit license.
