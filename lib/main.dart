import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:math';

void main() {
  runApp(const DailyTipsApp());
}

class DailyTipsApp extends StatelessWidget {
  const DailyTipsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daily Tips',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TipsHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TipsHomePage extends StatefulWidget {
  const TipsHomePage({super.key});

  @override
  State<TipsHomePage> createState() => _TipsHomePageState();
}

class _TipsHomePageState extends State<TipsHomePage> {
  // Predefined list of tips stored locally
  final List<String> _allTips = [
    "Start your day with a glass of water to stay hydrated.",
    "Take a 5-minute break every hour to rest your eyes.",
    "Practice deep breathing to reduce stress.",
    "Keep a gratitude journal to improve your mood.",
    "Take the stairs instead of the elevator for extra exercise.",
    "Read for at least 15 minutes a day to expand your knowledge.",
    "Organize your workspace for better productivity.",
    "Listen to your favorite music to boost your energy.",
    "Call a friend or family member to stay connected.",
    "Try a new healthy recipe to diversify your diet.",
    "Spend 10 minutes in nature to clear your mind.",
    "Practice good posture to prevent back pain.",
    "Set small, achievable goals for the day.",
    "Drink herbal tea in the evening to relax.",
    "Write down three things you learned today.",
    "Do a quick stretch to improve flexibility.",
    "Compliment someone to spread positivity.",
    "Turn off screens 30 minutes before bedtime.",
    "Take a different route to work for a change of scenery.",
    "Practice mindfulness for 5 minutes.",
    "Start your morning with positive affirmations.",
    "Keep a water bottle with you throughout the day.",
    "Take short walks during phone calls.",
    "Practice the 20-20-20 rule: every 20 minutes, look at something 20 feet away for 20 seconds.",
    "Write down tomorrow's priorities before going to bed.",
    "Try meal prepping on weekends to save time.",
    "Learn one new word in a foreign language each day.",
    "Practice active listening in conversations.",
    "Keep your desk clean and organized.",
    "Take deep breaths before responding to stressful situations.",
    "Celebrate small victories and accomplishments.",
    "Spend time with people who inspire and motivate you.",
    "Try a new hobby or creative activity.",
    "Practice saying 'no' to commitments that don't align with your goals.",
    "Take a few minutes each day to appreciate silence.",
    "Keep a book or podcast ready for commute time.",
    "Practice proper ergonomics while working.",
    "Set boundaries between work and personal time.",
    "Try cooking a meal from a different culture.",
    "Take time to appreciate art, music, or nature.",
    "Practice random acts of kindness.",
    "Keep a 'done' list alongside your 'to-do' list.",
    "Try the two-minute rule: if it takes less than two minutes, do it now.",
    "Learn to forgive yourself for mistakes.",
    "Practice progressive muscle relaxation before sleep.",
    "Keep healthy snacks within easy reach.",
    "Try journaling your thoughts and feelings.",
    "Take photos of moments that make you smile.",
    "Practice good digital hygiene by organizing your files.",
    "Learn something new about a topic that interests you.",
  ];

  // Currently displayed tip
  String _currentTip = "";

  // Set to store favorite tips (using tip text as identifier)
  Set<String> _favoriteTips = {};

  // Random number generator
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _showRandomTip();
  }

  /// Loads favorite tips from local storage using SharedPreferences
  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesList = prefs.getStringList('favorite_tips') ?? [];
      setState(() {
        _favoriteTips = favoritesList.toSet();
      });
    } catch (e) {
      // Handle error silently for simplicity
      debugPrint('Error loading favorites: $e');
    }
  }

  /// Saves favorite tips to local storage using SharedPreferences
  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('favorite_tips', _favoriteTips.toList());
    } catch (e) {
      // Handle error silently for simplicity
      debugPrint('Error saving favorites: $e');
    }
  }

  /// Displays a random tip from the predefined list
  void _showRandomTip() {
    setState(() {
      _currentTip = _allTips[_random.nextInt(_allTips.length)];
    });
  }

  /// Toggles the favorite status of the current tip
  void _toggleFavorite() {
    setState(() {
      if (_favoriteTips.contains(_currentTip)) {
        _favoriteTips.remove(_currentTip);
      } else {
        _favoriteTips.add(_currentTip);
      }
    });
    _saveFavorites();

    // Show a brief message to the user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _favoriteTips.contains(_currentTip)
              ? 'Tip added to favorites!'
              : 'Tip removed from favorites!',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Shows a dialog with all favorite tips
  void _showFavorites() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Your Favorite Tips'),
          content: SizedBox(
            width: double.maxFinite,
            child: _favoriteTips.isEmpty
                ? const Text('No favorite tips yet. Start adding some!')
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: _favoriteTips.length,
                    itemBuilder: (context, index) {
                      final tip = _favoriteTips.elementAt(index);
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            tip,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  /// Shares the current tip using the device's share functionality
  void _shareTip() {
    if (_currentTip.isNotEmpty) {
      Share.share(
        'Daily Tip: $_currentTip\n\n📱 Shared from Daily Tips app',
        subject: 'Daily Tip for You!',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Tips',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Button to view favorite tips
          IconButton(
            onPressed: _showFavorites,
            icon: const Icon(Icons.favorite),
            tooltip: 'View Favorites',
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Greeting text
              const Text(
                'Here\'s your daily tip:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),

              // Tip card
              Card(
                elevation: 8,
                shadowColor: Colors.grey.withValues(alpha: 0.3),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.blue.shade50, Colors.blue.shade100],
                    ),
                  ),
                  child: Column(
                    children: [
                      // Tip icon
                      Icon(
                        Icons.lightbulb,
                        size: 40,
                        color: Colors.blue.shade600,
                      ),
                      const SizedBox(height: 16),

                      // Tip text
                      Text(
                        _currentTip,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),

                      // Action buttons row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Favorite button
                          IconButton(
                            onPressed: _currentTip.isNotEmpty
                                ? _toggleFavorite
                                : null,
                            icon: Icon(
                              _favoriteTips.contains(_currentTip)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: _favoriteTips.contains(_currentTip)
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                            tooltip: _favoriteTips.contains(_currentTip)
                                ? 'Remove from favorites'
                                : 'Add to favorites',
                          ),

                          // Share button
                          IconButton(
                            onPressed: _currentTip.isNotEmpty
                                ? _shareTip
                                : null,
                            icon: const Icon(Icons.share, color: Colors.blue),
                            tooltip: 'Share this tip',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Button to get another tip
              ElevatedButton.icon(
                onPressed: _showRandomTip,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Get Another Tip',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
