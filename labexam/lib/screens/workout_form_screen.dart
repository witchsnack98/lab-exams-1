import 'package:flutter/material.dart';
import '../main.dart';

class WorkoutFormData {
  final String name;
  final String duration;
  final String calories;

  WorkoutFormData({
    required this.name,
    required this.duration,
    required this.calories,
  });
}

class WorkoutFormScreen extends StatefulWidget {
  final String? workoutName;
  final String? workoutDuration;
  final String? workoutCalories;

  const WorkoutFormScreen({
    Key? key,
    this.workoutName,
    this.workoutDuration,
    this.workoutCalories,
  }) : super(key: key);

  @override
  State<WorkoutFormScreen> createState() => _WorkoutFormScreenState();
}

class _WorkoutFormScreenState extends State<WorkoutFormScreen> {
  late GlobalKey<FormState> _formKey;
  late TextEditingController _nameController;
  late TextEditingController _durationController;
  late TextEditingController _caloriesController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _nameController = TextEditingController(text: widget.workoutName ?? '');
    _durationController = TextEditingController(text: widget.workoutDuration ?? '');
    _caloriesController = TextEditingController(text: widget.workoutCalories ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _durationController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  String? _validateWorkoutName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Workout name is required';
    }
    if (value.length < 3) {
      return 'Workout name must be at least 3 characters';
    }
    if (value.length > 50) {
      return 'Workout name cannot exceed 50 characters';
    }
    return null;
  }

  String? _validateDuration(String? value) {
    if (value == null || value.isEmpty) {
      return 'Duration is required';
    }
    // Check if it matches format like "30 min" or just "30"
    final pattern = RegExp(r'^\d+\s*(min|mins|minutes|m)?$');
    if (!pattern.hasMatch(value)) {
      return 'Duration must be in format: "30" or "30 min"';
    }
    final number = int.tryParse(value.split(RegExp(r'\s+'))[0]);
    if (number == null || number <= 0 || number > 480) {
      return 'Duration must be between 1 and 480 minutes';
    }
    return null;
  }

  String? _validateCalories(String? value) {
    if (value == null || value.isEmpty) {
      return 'Calories is required';
    }
    final calories = int.tryParse(value);
    if (calories == null) {
      return 'Calories must be a number';
    }
    if (calories <= 0 || calories > 10000) {
      return 'Calories must be between 1 and 10000';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _isLoading = true;
      });

      // Simulate form submission
      Future.delayed(const Duration(milliseconds: 800), () {
        final formData = WorkoutFormData(
          name: _nameController.text.trim(),
          duration: _durationController.text.trim(),
          calories: _caloriesController.text.trim(),
        );

        Navigator.of(context).pop(formData);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fix the errors in the form'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workoutName == null ? 'Add Workout' : 'Edit Workout'),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Workout Name Field
              Text(
                'Workout Name',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'e.g., Morning Run',
                  prefixIcon: const Icon(Icons.fitness_center),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                validator: _validateWorkoutName,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              // Duration Field
              Text(
                'Duration',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _durationController,
                decoration: InputDecoration(
                  hintText: 'e.g., 30 min',
                  prefixIcon: const Icon(Icons.schedule),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  helperText: 'Enter duration (e.g., "30" or "30 min")',
                ),
                validator: _validateDuration,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),

              // Calories Field
              Text(
                'Calories Burned',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _caloriesController,
                decoration: InputDecoration(
                  hintText: 'e.g., 250',
                  prefixIcon: const Icon(Icons.local_fire_department),
                  suffix: const Text('kcal'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: _validateCalories,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 30),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          widget.workoutName == null ? 'Add Workout' : 'Update Workout',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 12),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: _isLoading ? null : () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: const BorderSide(color: Colors.blue),
                  ),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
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
