import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course_model.dart';
import '../controllers/course_controller.dart';
import '../utils/validators/app_validators.dart';
import 'theme/app_theme.dart';

class AddEditCourseScreen extends StatefulWidget {
  final CourseModel? course;

  const AddEditCourseScreen({super.key, this.course});

  @override
  State<AddEditCourseScreen> createState() => _AddEditCourseScreenState();
}

class _AddEditCourseScreenState extends State<AddEditCourseScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  bool get _isEditing => widget.course != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.course?.title ?? '');
    _descriptionController = TextEditingController(text: widget.course?.description ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      final courseController = Provider.of<CourseController>(context, listen: false);
      
      bool success = false;
      if (_isEditing) {
        success = await courseController.updateCourse(
          widget.course!.id!,
          _titleController.text.trim(),
          _descriptionController.text.trim(),
        );
      } else {
        success = await courseController.addCourse(
          _titleController.text.trim(),
          _descriptionController.text.trim(),
        );
      }

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditing ? 'Course updated successfully!' : 'Course added successfully!'),
            backgroundColor: AppTheme.successColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        // If we edited a course, we should return the updated course back to details page
        if (_isEditing) {
          final updated = widget.course!.copyWith(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
          );
          Navigator.pop(context, updated);
        } else {
          Navigator.pop(context);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(courseController.errorMessage ?? 'An error occurred. Please try again.'),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<CourseController>().isActionLoading;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Course' : 'Add Course',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isEditing ? 'Modify Course Details' : 'Create New Course',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Fill in the title and description to save your course.',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 32),
                
                // Title Field
                const Text(
                  'Course Title',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _titleController,
                  enabled: !isLoading,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'e.g., Introduction to Computer Science',
                    prefixIcon: Icon(Icons.title_rounded, color: AppTheme.textSecondary),
                  ),
                  validator: (value) => AppValidators.requiredFieldValidator(value, 'Course Title'),
                ),
                const SizedBox(height: 24),
                
                // Description Field
                const Text(
                  'Course Description',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  enabled: !isLoading,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    hintText: 'Enter comprehensive details about the course...',
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 96.0), // Align icon with top of multiline
                      child: Icon(Icons.description_rounded, color: AppTheme.textSecondary),
                    ),
                    alignLabelWithHint: true,
                  ),
                  validator: (value) => AppValidators.requiredFieldValidator(value, 'Course Description'),
                ),
                const SizedBox(height: 48),
                
                // Action Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isEditing ? Colors.purple : AppTheme.primary,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(_isEditing ? 'Save Changes' : 'Create Course'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
