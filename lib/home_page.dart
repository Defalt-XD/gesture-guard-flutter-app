// Import Flutter material package and other required pages
import 'package:flutter/material.dart';
import 'package:my_project/activity_goals_page.dart';
import 'package:my_project/chat_box_page.dart';
import 'package:my_project/activity_analysis_page.dart';
import 'profile_page.dart';

// HomePage is a stateful widget that serves as the main dashboard
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

// State class for HomePage
class HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // Index for bottom navigation

  // State for activity tracking
  int _steps = 0;
  int _calories = 0;
  int _workoutMinutes = 0;

  @override
  void initState() {
    super.initState();
    // Simulate step, calories, and workout updates
    _simulateActivity();
  }

  // Simulate activity data (replace with real logic or sensors as needed)
  void _simulateActivity() async {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        _steps += 100;
        _calories += 5;
        _workoutMinutes += 1;
      });
      return true; // Keep running
    });
  }

  // Function to handle the navigation logic
  void _onItemTapped(int index) {
    if (index == 1) {
      // Recommendations index
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RecommendationsPage()),
      );
    } else if (index == 2) {
      // History index
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const HistoryPage()),
      );
    } else if (index == 3) {
      // Settings index
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SettingsPage()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.black45,
          ),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
        actions: [
          // Inside your HomePage's AppBar actions:

          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.person),
                          title: const Text('View Profile'),
                          onTap: () {
                            Navigator.pop(context);
                            // Navigate to Profile Page when tapped
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const ProfilePage()), // Navigate to ProfilePage
                            );
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.edit),
                          title: const Text('Edit Profile'),
                          onTap: () {
                            Navigator.pop(context);
                            // Handle Edit Profile action
                          },
                        ),
                        ListTile(
                          leading: const Icon(Icons.logout),
                          title: const Text('Log Out'),
                          onTap: () {
                            Navigator.pop(context);
                            // Handle Logout action
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('Assets/images/homepage.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Step, Calories, and Workout Duration Counters Column
              Column(
                children: [
                  // Step Counter Card
                  _counterCard(
                    context,
                    icon: Icons.directions_walk,
                    title: 'Steps: $_steps',
                    subtitle: 'Keep moving!',
                    color: Colors.white,
                  ),
                  // Calories Counter Card
                  _counterCard(
                    context,
                    icon: Icons.local_fire_department,
                    title: 'Calories: $_calories',
                    subtitle: 'Keep burning those calories!',
                    color: Colors.white,
                  ),
                  // Workout Duration Card
                  _counterCard(
                    context,
                    icon: Icons.access_time,
                    title: 'Workout Duration: $_workoutMinutes min',
                    subtitle: 'Great effort!',
                    color: Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 35), // Space between counters and buttons

              // First Row: Activity Goals and Chat Box Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // First Button: Activity Goals
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: _navigationButton(
                      context,
                      icon: Icons.flag,
                      label: 'Activity Goals',
                      color: Colors.brown,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ActivityGoals()),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 5), // Space between buttons

                  // Second Button: Chat Box
                  _navigationButton(
                    context,
                    icon: Icons.chat,
                    label: 'Chat Box',
                    color: Colors.teal,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ChatBoxPage()),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20), // Space between rows

              // Second Row: Activities Analysis Button
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Third Button: Activities Analysis
                  _navigationButton(
                    context,
                    icon: Icons.analytics,
                    label: 'Activities Analysis',
                    color: Colors.blueGrey,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ActivityAnalysis()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor:
            Colors.purple, // Set your preferred background color here
        selectedItemColor: Colors.black, // Color of selected item
        unselectedItemColor: Colors.grey, // Color of unselected item
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.recommend),
            label: 'Recommendations',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  // Counter Card Widget for displaying steps, calories, and workout duration
  Widget _counterCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    style: TextStyle(
                        fontSize: 16, color: Color.fromRGBO(0, 0, 255, 0.7)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Navigation Button Widget for Activity Goals, Chat Box, and Activities Analysis
  Widget _navigationButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(
            vertical: 20, horizontal: 30), // Square shape
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(40)),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.white),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// SettingsPage class to display app settings
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.grey,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: const BoxDecoration(
          color: Colors.blueGrey,
        ),
        child: ListView(
          children: [
            const ListTile(
              title: Text(
                'Notifications',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              subtitle: Text('Enable or disable notifications',
                  style: TextStyle(color: Colors.white70)),
              trailing: Switch(
                  value: true, onChanged: null), // Default value for switch
            ),
            const Divider(),
            const ListTile(
              title: Text(
                'Language',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              subtitle: Text('Choose app language',
                  style: TextStyle(color: Colors.white70)),
              trailing: Icon(Icons.language, color: Colors.white),
            ),
            const Divider(),
            const ListTile(
              title: Text(
                'Dark Mode',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              subtitle: Text('Enable or disable dark mode',
                  style: TextStyle(color: Colors.white70)),
              trailing: Switch(
                  value: false, onChanged: null), // Default value for switch
            ),
          ],
        ),
      ),
    );
  }
}

// HistoryPage class to show user activity history
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity History'),
        backgroundColor: Colors.grey,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: const BoxDecoration(
          color: Colors.blueGrey,
        ),
        child: ListView(
          children: [
            const Text(
              'Today',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            _historyItem('Running', '30 min', 'Burned 250 calories'),
            _historyItem('Cycling', '20 min', 'Burned 150 calories'),
            const Divider(),
            const Text(
              'Last Week',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            _historyItem('Yoga', '1 hour', 'Burned 200 calories'),
            _historyItem('Swimming', '45 min', 'Burned 400 calories'),
            const Divider(),
            const Text(
              'Last Month',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            _historyItem('Running', '1 hour', 'Burned 600 calories'),
            _historyItem('Cycling', '2 hours', 'Burned 800 calories'),
          ],
        ),
      ),
    );
  }

  // Widget to display each activity in history
  Widget _historyItem(String activity, String duration, String details) {
    return ListTile(
      leading: const Icon(Icons.fitness_center, color: Colors.white),
      title: Text(activity, style: const TextStyle(color: Colors.white)),
      subtitle: Text('$duration - $details',
          style: const TextStyle(color: Colors.white70)),
    );
  }
}

// RecommendationsPage class
class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key});

  // Simulated backend logic for recommendations
  List<Map<String, String>> _getRecommendations() {
    // In a real app, fetch from backend or use ML/AI here
    return [
      {
        'icon': 'directions_walk',
        'title': 'Increase daily steps',
        'subtitle': 'Aim for 12,000 steps per day.'
      },
      {
        'icon': 'local_fire_department',
        'title': 'Burn more calories',
        'subtitle': 'Try adding 10 more minutes to your workout.'
      },
      {
        'icon': 'access_time',
        'title': 'Maintain workout consistency',
        'subtitle': 'Exercise at least 4 times a week.'
      },
      {
        'icon': 'self_improvement',
        'title': 'Stretch Regularly',
        'subtitle': 'Incorporate stretching before and after workouts.'
      },
      {
        'icon': 'water_drop',
        'title': 'Stay Hydrated',
        'subtitle': 'Drink at least 8 glasses of water daily.'
      },
      {
        'icon': 'bedtime',
        'title': 'Prioritize Sleep',
        'subtitle': 'Aim for 7-8 hours of sleep every night.'
      },
      {
        'icon': 'favorite',
        'title': 'Monitor Heart Rate',
        'subtitle': 'Track your heart rate during workouts.'
      },
      {
        'icon': 'spa',
        'title': 'Mindfulness',
        'subtitle': 'Try meditation or breathing exercises.'
      },
    ];
  }

  IconData _iconFromString(String iconName) {
    switch (iconName) {
      case 'directions_walk':
        return Icons.directions_walk;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'access_time':
        return Icons.access_time;
      case 'self_improvement':
        return Icons.self_improvement;
      case 'water_drop':
        return Icons.water_drop;
      case 'bedtime':
        return Icons.bedtime;
      case 'favorite':
        return Icons.favorite;
      case 'spa':
        return Icons.spa;
      default:
        return Icons.star;
    }
  }

  @override
  Widget build(BuildContext context) {
    final recommendations = _getRecommendations();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recommendations'),
        backgroundColor: Colors.grey,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: const BoxDecoration(
          color: Colors.blueGrey,
        ),
        child: ListView.builder(
          itemCount: recommendations.length,
          itemBuilder: (context, index) {
            final rec = recommendations[index];
            return ListTile(
              leading: Icon(_iconFromString(rec['icon']!), color: Colors.white),
              title: Text(rec['title']!,
                  style: const TextStyle(color: Colors.white)),
              subtitle: Text(rec['subtitle']!,
                  style: const TextStyle(color: Colors.white70)),
            );
          },
        ),
      ),
    );
  }
}
