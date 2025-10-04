# Taskati - Task Management Application

Taskati is a modern, feature-rich task management application built with Flutter. It provides users with a comprehensive platform to organize, track, and manage their daily tasks efficiently.

## Features

### Authentication System
- User registration with email verification
- Secure login with remember me functionality
- Password reset and forgot password options
- Email verification and resend verification
- Session management with automatic logout

### Task Management
- Create, edit, and delete tasks
- Set task priority and status tracking
- Time-based task scheduling with start and end times
- Color-coded task organization
- Task status management (Todo, In Progress, Completed)
- Real-time task updates

### User Profile Management
- Complete user profile customization
- Profile image upload and management
- Update personal information (name, email, phone)
- Secure password change functionality
- Account settings management

### User Interface
- Modern and intuitive design
- Dark and light theme support
- Responsive layout for different screen sizes
- Smooth animations and transitions
- Material Design 3 components

### Additional Features
- Offline data persistence
- Real-time synchronization with backend API
- Error handling with user-friendly messages
- Form validation and input sanitization
- Loading states and progress indicators

## Technical Architecture

### State Management
- BLoC pattern implementation for predictable state management
- Provider pattern for theme and user preferences
- Cubit classes for business logic separation

### Project Structure
```
lib/
├── core/
│   ├── api/           # API services and endpoints
│   ├── models/        # Data models
│   ├── providers/     # Provider classes
│   ├── theme/         # Theme configuration
│   ├── utils/         # Utility functions
│   └── widgets/       # Reusable widgets
├── features/
│   ├── auth/          # Authentication feature
│   ├── home/          # Home screen and navigation
│   ├── profile/       # User profile management
│   ├── splash/        # Splash screen
│   └── tasks/         # Task management
├── app.dart           # Main app configuration
└── main.dart          # Application entry point
```

### Dependencies
- **flutter_bloc**: State management
- **provider**: Additional state management
- **http**: API communication
- **shared_preferences**: Local data storage
- **image_picker**: Profile image selection
- **intl**: Internationalization support
- **equatable**: Value equality implementation

## Getting Started

### Prerequisites
- Flutter SDK (version 3.8.1 or higher)
- Dart SDK
- Android Studio or VS Code
- Android/iOS emulator or physical device

### Installation

1. Clone the repository:
```bash
git clone https://github.com/mahmoud-y0usef/taskati_app.git
cd taskati_app/taskati
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate launcher icons:
```bash
flutter pub run flutter_launcher_icons:main
```

4. Run the application:
```bash
flutter run
```

### Configuration

1. **API Configuration**: Update the base URL in `lib/core/api/endpoints.dart`
2. **App Icons**: Replace icons in `assets/images/` directory
3. **App Name**: Modify app name in `pubspec.yaml` and platform-specific files

## API Integration

The application integrates with a RESTful API for:
- User authentication and authorization
- Task CRUD operations
- Profile management
- Image upload functionality

### API Endpoints
- `/login` - User authentication
- `/register` - User registration
- `/me` - Get current user profile
- `/tasks` - Task management
- `/image` - Profile image upload

## Build and Deployment

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Development Guidelines

### Code Style
- Follow Dart and Flutter best practices
- Use meaningful variable and function names
- Implement proper error handling
- Add comments for complex logic
- Maintain consistent code formatting

### State Management
- Use BLoC pattern for complex state management
- Implement proper separation of concerns
- Handle loading and error states appropriately
- Use equatable for state comparison

### Testing
- Write unit tests for business logic
- Implement widget tests for UI components
- Add integration tests for critical user flows

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please create an issue in the GitHub repository or contact the development team.

## Changelog

### Version 1.0.0
- Initial release
- Complete authentication system
- Task management functionality
- Profile management
- Theme support
- API integration
