// Import Flutter material package for UI components
import 'package:flutter/material.dart';

// ActivityGoals is a stateful widget for selecting and tracking activity goals
class ActivityGoals extends StatefulWidget {
  const ActivityGoals({super.key});

  @override
  ActivityGoalsState createState() => ActivityGoalsState();
}

// State class for ActivityGoals
class ActivityGoalsState extends State<ActivityGoals> {
  // Map of activity categories and their activities
  final Map<String, List<String>> _activities = {
    'Physical Activities': [
      'Running',
      'Cycling',
      'Swimming',
      'Walking',
      'Gym Workouts'
    ],
    'Daily Living Activities': [
      'Cooking',
      'Cleaning',
      'Eating',
      'Drinking',
      'Sleeping'
    ],
    'Sedentary Activities': [
      'Reading',
      'Watching TV',
      'Meditation',
      'Using Mobiles',
      'Playing Video Games'
    ],
    'Transportation Activities': [
      'Walking',
      'Driving',
      'Public Transport',
      'Cycling'
    ],
  };

  // Map to track selected activities for each category
  final Map<String, Set<String>> _selectedActivities = {
    'Physical Activities': {},
    'Daily Living Activities': {},
    'Sedentary Activities': {},
    'Transportation Activities': {},
  };

  String? _selectedCategory; // Currently selected category

  @override
  Widget build(BuildContext context) {
    // Build the activity goals page UI
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Activity Goals',
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black45),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'Assets/images/activity_goals.jpg', // Path to your background image
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Your Activity',
                  style: TextStyle(
                      fontSize: 25,
                      color: Colors.black45,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _mainDropdown(),
                if (_selectedCategory != null)
                  _subDropdownWithCheckboxes(_selectedCategory!),
                const SizedBox(height: 20),
                const Text(
                  'Selected Activities:',
                  style: TextStyle(
                      fontSize: 25,
                      color: Colors.black45,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    children: _selectedActivities.entries.expand((entry) {
                      return entry.value.map((activity) {
                        return ListTile(
                          title: Text(activity),
                          onLongPress: () =>
                              _showRemoveDialog(entry.key, activity),
                        );
                      }).toList();
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: _saveSelectedActivities,
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black45,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 12),
                    ),
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget for the main dropdown to select activity category
  Widget _mainDropdown() {
    return DropdownButton<String>(
      hint: const Text('Select Category'),
      isExpanded: true,
      value: _selectedCategory,
      onChanged: (String? newValue) {
        setState(() {
          _selectedCategory = newValue;
        });
      },
      items: _activities.keys.map((String category) {
        return DropdownMenuItem<String>(
          value: category,
          child: Text(category),
        );
      }).toList(),
    );
  }

  // Widget for the sub-dropdown with checkboxes for activities in the selected category
  Widget _subDropdownWithCheckboxes(String category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              category,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                setState(() {
                  _selectedCategory = null;
                });
              },
            ),
          ],
        ),
        ..._activities[category]!.map((String activity) {
          return CheckboxListTile(
            title: Text(activity),
            value: _selectedActivities[category]!.contains(activity),
            onChanged: (bool? value) {
              setState(() {
                if (value == true) {
                  _selectedActivities[category]!.add(activity);
                } else {
                  _selectedActivities[category]!.remove(activity);
                }
              });
            },
          );
        }),
        ElevatedButton(
          onPressed: () {
            setState(() {
              _selectedCategory = null;
            });
          },
          child: const Text('OK'),
        ),
      ],
    );
  }

  // Show dialog to confirm removal of an activity from selected activities
  void _showRemoveDialog(String category, String activity) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remove Activity'),
          content: Text('Do you want to remove "$activity" from "$category"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedActivities[category]?.remove(activity);
                });
                Navigator.of(context).pop();
              },
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }

  // Save the selected activities and show a confirmation message
  void _saveSelectedActivities() {
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Activities saved successfully!')),
    );
  }
}
