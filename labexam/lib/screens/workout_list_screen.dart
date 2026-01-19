import 'package:flutter/material.dart';
import 'workout_form_screen.dart';
import 'workout_detail_screen.dart';
import '../main.dart';

class Workout {
  final String id;
  String name;
  String duration;
  String difficulty;
  String category;
  String calories;

  Workout({
    required this.id,
    required this.name,
    required this.duration,
    required this.difficulty,
    required this.category,
    this.calories = '0',
  });
}

class WorkoutListScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool)? onThemeToggle;

  const WorkoutListScreen({
    Key? key,
    this.isDarkMode = false,
    this.onThemeToggle,
  }) : super(key: key);

  @override
  State<WorkoutListScreen> createState() => _WorkoutListScreenState();
}

class _WorkoutListScreenState extends State<WorkoutListScreen>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _fabAnimationController;
  late Animation<double> _fabScaleAnimation;

  List<Workout> _workouts = [
    Workout(
      id: '1',
      name: 'Morning Run',
      duration: '30 min',
      difficulty: 'Easy',
      category: 'Cardio',
      calories: '300',
    ),
    Workout(
      id: '2',
      name: 'Upper Body Strength',
      duration: '45 min',
      difficulty: 'Hard',
      category: 'Strength',
      calories: '450',
    ),
    Workout(
      id: '3',
      name: 'Yoga & Stretching',
      duration: '20 min',
      difficulty: 'Easy',
      category: 'Flexibility',
      calories: '150',
    ),
    Workout(
      id: '4',
      name: 'Leg Day Workout',
      duration: '50 min',
      difficulty: 'Hard',
      category: 'Strength',
      calories: '500',
    ),
    Workout(
      id: '5',
      name: 'HIIT Training',
      duration: '25 min',
      difficulty: 'Medium',
      category: 'Cardio',
      calories: '400',
    ),
  ];

  List<Workout> _filteredWorkouts = [];

  @override
  void initState() {
    super.initState();
    _filteredWorkouts = List.from(_workouts);

    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _fabScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabAnimationController, curve: Curves.elasticOut),
    );

    _fabAnimationController.forward();

    _searchController.addListener(_filterWorkouts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fabAnimationController.dispose();
    super.dispose();
  }

  void _filterWorkouts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredWorkouts = List.from(_workouts);
      } else {
        _filteredWorkouts = _workouts
            .where((workout) =>
                workout.name.toLowerCase().contains(query) ||
                workout.category.toLowerCase().contains(query) ||
                workout.difficulty.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _deleteWorkout(String id) {
    setState(() {
      _workouts.removeWhere((workout) => workout.id == id);
      _filterWorkouts();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Workout deleted')),
    );
  }

  void _editWorkout(Workout workout) {
    Navigator.of(context)
        .push<WorkoutFormData>(
          MaterialPageRoute(
            builder: (context) => WorkoutFormScreen(
              workoutName: workout.name,
              workoutDuration: workout.duration,
              workoutCalories: workout.calories,
            ),
          ),
        )
        .then((formData) {
          if (formData != null) {
            setState(() {
              workout.name = formData.name;
              workout.duration = formData.duration;
              workout.calories = formData.calories;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Workout updated successfully')),
            );
          }
        });
  }

  void _showWorkoutDialog(Workout? workout) {
    Navigator.of(context)
        .push<WorkoutFormData>(
          MaterialPageRoute(
            builder: (context) => const WorkoutFormScreen(),
          ),
        )
        .then((formData) {
          if (formData != null) {
            setState(() {
              _workouts.add(
                Workout(
                  id: DateTime.now().toString(),
                  name: formData.name,
                  duration: formData.duration,
                  difficulty: 'Medium',
                  category: 'Cardio',
                  calories: formData.calories,
                ),
              );
            });
            _filterWorkouts();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Workout added successfully')),
            );
          }
        });
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;
      case 'Medium':
        return Colors.orange;
      case 'Hard':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Cardio':
        return Icons.favorite;
      case 'Strength':
        return Icons.fitness_center;
      case 'Flexibility':
        return Icons.self_improvement;
      default:
        return Icons.sports;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout List'),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          GestureDetector(
            onTap: () {
              myAppKey.currentState?.toggleTheme(!isDarkMode);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? Colors.grey.shade800
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isDarkMode ? 'Dark' : 'Light',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            color: Colors.blue,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search workouts...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          _searchController.clear();
                        },
                        child: const Icon(Icons.clear),
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),
          // Results Counter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '${_filteredWorkouts.length} workout${_filteredWorkouts.length != 1 ? 's' : ''}',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
          ),
          // Workout List
          Expanded(
            child: _filteredWorkouts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.fitness_center,
                          size: 60,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _searchController.text.isEmpty
                              ? 'No workouts yet'
                              : 'No workouts found',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ReorderableListView(
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (newIndex > oldIndex) {
                          newIndex -= 1;
                        }
                        final item = _filteredWorkouts.removeAt(oldIndex);
                        _filteredWorkouts.insert(newIndex, item);
                        _workouts = List.from(_filteredWorkouts);
                      });
                    },
                    children: [
                      for (int index = 0; index < _filteredWorkouts.length; index++)
                        _buildWorkoutTile(
                          _filteredWorkouts[index],
                          index,
                        ),
                    ],
                  ),
          ),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: _fabScaleAnimation,
        child: FloatingActionButton(
          onPressed: () => _showWorkoutDialog(null),
          backgroundColor: Colors.blue,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildWorkoutTile(Workout workout, int index) {
    return Dismissible(
      key: Key(workout.id),
      background: Container(
        color: Colors.green,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      secondaryBackground: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        if (direction == DismissDirection.endToStart) {
          _deleteWorkout(workout.id);
        } else if (direction == DismissDirection.startToEnd) {
          _editWorkout(workout);
        }
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        elevation: 2,
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => WorkoutDetailScreen(workout: workout),
              ),
            );
          },
          child: ListTile(
            leading: ReorderableDragStartListener(
              index: index,
              child: Icon(
                _getCategoryIcon(workout.category),
                color: Colors.blue,
              ),
            ),
            title: Text(
              workout.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.schedule, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(workout.duration),
                const SizedBox(width: 16),
                Icon(Icons.local_fire_department, size: 14, color: Colors.orange),
                const SizedBox(width: 4),
                Text('${workout.calories} kcal'),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getDifficultyColor(workout.difficulty).withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                workout.difficulty,
                style: TextStyle(
                  color: _getDifficultyColor(workout.difficulty),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
