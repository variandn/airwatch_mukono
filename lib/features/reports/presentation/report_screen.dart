import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final _descriptionController = TextEditingController();
  bool _isLocationAttached = false;
  bool _isPhotoAttached = false;

  void _submitReport() {
    // Show success snackbar and pop
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report submitted successfully')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report an Issue'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Help us track pollution',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Report odors, dust, or visible pollution in your area.',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Description (What do you smell or see?)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                _isLocationAttached ? Icons.location_on : Icons.location_off_outlined,
                color: _isLocationAttached ? AppColors.primary : Colors.grey,
              ),
              title: const Text('Attach Current Location (GPS)'),
              trailing: Switch(
                value: _isLocationAttached,
                activeColor: AppColors.primary,
                onChanged: (val) => setState(() => _isLocationAttached = val),
              ),
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                _isPhotoAttached ? Icons.photo : Icons.add_a_photo_outlined,
                color: _isPhotoAttached ? AppColors.primary : Colors.grey,
              ),
              title: const Text('Attach Photo'),
              trailing: TextButton(
                onPressed: () => setState(() => _isPhotoAttached = true),
                child: Text(_isPhotoAttached ? 'Change' : 'Add'),
              ),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: _submitReport,
              child: const Text('Submit Report'),
            ),
          ],
        ),
      ),
    );
  }
}
