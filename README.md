# 📱 Daily Tips - Flutter Mobile App

A simple, beginner-friendly Flutter mobile application that displays daily tips to help users improve their lifestyle. The app works completely offline and includes a favorites feature for saving preferred tips.

## ✨ Features

- **🔄 Random Tips**: Display random tips from a curated list of 50 helpful lifestyle tips
- **💝 Favorites**: Save and view your favorite tips locally using SharedPreferences
- **📤 Share Tips**: Share any tip with friends via social media, messaging apps, or email
- **📱 Offline First**: Works completely offline - no internet connection required
- **🎨 Clean UI**: Modern Material 3 design with beautiful card layout
- **🔄 Easy Navigation**: Simple one-screen interface with intuitive controls

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.9.0 or higher)
- Dart SDK (included with Flutter)
- Android Studio, VS Code, or your preferred IDE
- An Android/iOS device or emulator for testing

### Installation

1. **Clone or download this project**
   ```bash
   git clone <your-repo-url>
   cd tips
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🏗️ Project Structure

```
lib/
├── main.dart                 # Main application entry point and UI
test/
├── widget_test.dart          # Widget tests for the app
pubspec.yaml                  # Dependencies and project configuration
```

## 🎯 How to Use

1. **Launch the app** - You'll see a welcome screen with a random daily tip
2. **Get another tip** - Tap the "Get Another Tip" button to see a new random tip
3. **Add to favorites** - Tap the heart icon below any tip to save it to your favorites
4. **Share a tip** - Tap the share icon below any tip to share it with friends
5. **View favorites** - Tap the heart icon in the app bar to see all your saved tips
6. **Remove favorites** - Tap the filled heart icon to remove a tip from favorites

## 🛠️ Key Components

### Dependencies

- `flutter`: Core Flutter framework
- `shared_preferences: ^2.2.2`: For local storage of favorite tips
- `share_plus: ^7.2.2`: For sharing tips with other apps
- `cupertino_icons`: iOS-style icons

### Main Features Implementation

#### 1. **Random Tip Generation**
```dart
void _showRandomTip() {
  setState(() {
    _currentTip = _allTips[_random.nextInt(_allTips.length)];
  });
}
```

#### 2. **Local Storage for Favorites**
```dart
// Save favorites
Future<void> _saveFavorites() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setStringList('favorite_tips', _favoriteTips.toList());
}

// Load favorites
Future<void> _loadFavorites() async {
  final prefs = await SharedPreferences.getInstance();
  final favoritesList = prefs.getStringList('favorite_tips') ?? [];
  setState(() {
    _favoriteTips = favoritesList.toSet();
  });
}
```

#### 3. **Material 3 Design**
- Modern card-based layout
- Gradient backgrounds
- Proper spacing and typography
- Intuitive iconography

#### 4. **Share Functionality**
```dart
void _shareTip() {
  if (_currentTip.isNotEmpty) {
    Share.share(
      'Daily Tip: $_currentTip\n\n📱 Shared from Daily Tips app',
      subject: 'Daily Tip for You!',
    );
  }
}
```

## 🎨 UI Components

- **App Bar**: Contains the app title and favorites access button
- **Tip Card**: Beautifully designed card displaying the current tip with:
  - Lightbulb icon
  - Tip text with proper typography
  - Favorite toggle button
- **Action Button**: Large, prominent button to get another tip
- **Favorites Dialog**: Modal dialog showing all saved favorite tips

## 🧪 Testing

The app includes comprehensive widget tests covering:

- Initial app loading and UI elements
- Button functionality
- Favorites dialog interaction
- Favorite toggle functionality

Run tests with:
```bash
flutter test
```

## 📦 Tips Data

The app includes 50 carefully curated lifestyle tips covering:

- **Health & Wellness**: Hydration, breathing exercises, posture, nutrition
- **Productivity**: Workspace organization, goal setting, breaks, time management
- **Mental Health**: Gratitude journaling, mindfulness, nature time, stress relief
- **Social Connection**: Calling friends, spreading positivity, active listening
- **Learning**: Reading habits, daily learning goals, new skills
- **Sleep & Rest**: Screen time management, relaxation techniques
- **Personal Growth**: Self-forgiveness, celebrating victories, trying new things
- **Digital Wellness**: File organization, digital hygiene, proper ergonomics

## 🔄 Extending the App

### Adding More Tips

To add more tips, simply extend the `_allTips` list in `main.dart`:

```dart
final List<String> _allTips = [
  // Existing tips...
  "Your new tip here",
  "Another helpful tip",
];
```

### Adding New Features

Some ideas for extending the app:

1. **Categories**: Group tips by categories (health, productivity, etc.)
2. **Daily Notifications**: Remind users to check their daily tip
3. **Custom Tips**: Allow users to add their own tips
4. **Tip History**: Track which tips have been viewed
5. **Social Features**: Share tips within a community
6. **Offline Sync**: Backup and restore favorites across devices

## 🎓 Learning Notes

This app demonstrates several important Flutter concepts:

- **StatefulWidget**: Managing app state and user interactions
- **Local Storage**: Using SharedPreferences for data persistence
- **Material Design**: Implementing Material 3 design principles
- **Widget Testing**: Writing comprehensive tests for Flutter widgets
- **Async Programming**: Handling asynchronous operations with Future/async/await

## 🤝 Contributing

This is a beginner-friendly project! Feel free to:

- Add more tips to the collection
- Improve the UI/UX design
- Add new features
- Fix bugs or improve code comments
- Enhance the test coverage

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 💡 Tips for Beginners

- **Study the code comments**: Each major function is well-documented
- **Experiment with the UI**: Try changing colors, fonts, or layouts
- **Add debugging**: Use `print()` statements to understand the flow
- **Read Flutter docs**: The official Flutter documentation is excellent
- **Join the community**: Flutter has a great community for learning

---

**Happy Coding!** 🚀
