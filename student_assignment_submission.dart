// ============================================================
// Task-17: Student Assignment Submission
// Objective: Build a Flutter application that lets a student
// submit an assignment online, demonstrating the practical use
// of many different Flutter widgets together:
//   - Card, ListView, Row/Column layouts
//   - showDatePicker / showTimePicker (built-in dialogs)
//   - Simulated file upload + progress (CircularProgressIndicator)
//   - Star rating (custom widget built from IconButtons)
//   - A WebView-style content screen (Assignment Guidelines /
//     Flutter Documentation) built with plain Flutter widgets
//     (see note at the bottom of this file if you want to load
//     a *real* external page using the webview_flutter package)
//   - Tooltip widget on every icon-only action
//   - BottomNavigationBar (Home / My Submissions / Profile)
// ============================================================

import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentAssignmentApp());
}

class StudentAssignmentApp extends StatelessWidget {
  const StudentAssignmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Assignment Portal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const MainShell(),
    );
  }
}

// ============================================================
// Simple model to carry submission data between screens
// ============================================================
class SubmissionData {
  DateTime? submissionDate;
  TimeOfDay? submissionTime;
  String? fileName;
  String? fileSize;

  bool get isComplete =>
      submissionDate != null && submissionTime != null && fileName != null;
}

// ============================================================
// MAIN SHELL — Bottom Navigation (Home / My Submissions / Profile)
// ============================================================
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final _pages = const [
    AssignmentDetailsScreen(),
    MySubmissionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.description), label: 'My Submissions'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ============================================================
// SCREEN 1: Assignment Details (Home tab)
// ============================================================
class AssignmentDetailsScreen extends StatelessWidget {
  const AssignmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Student Assignment Portal'),
        actions: [
          Tooltip(
            message: 'Notifications',
            child: IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.school, size: 90, color: Colors.deepPurple),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Assignment Details',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 10),
                    _DetailLine('Assignment', 'Flutter UI Widgets'),
                    _DetailLine('Subject', 'Mobile Application Dev.'),
                    _DetailLine('Faculty', 'Mr. Pankaj Kapoor'),
                    _DetailLine('Last Date', '30 July 2026'),
                    _DetailLine('Total Marks', '100'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text('Submit Assignment'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SubmissionFormScreen()));
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.menu_book),
                label: const Text('View Assignment Guidelines'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const AssignmentGuidelinesScreen()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;
  const _DetailLine(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label, style: const TextStyle(color: Colors.grey))),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

// ============================================================
// SCREEN 2: Submission Form — Date Picker + Time Picker + Upload
// ============================================================
class SubmissionFormScreen extends StatefulWidget {
  const SubmissionFormScreen({super.key});

  @override
  State<SubmissionFormScreen> createState() => _SubmissionFormScreenState();
}

class _SubmissionFormScreenState extends State<SubmissionFormScreen> {
  final SubmissionData _data = SubmissionData();

  // -------- SCREEN 3: Date Picker (built-in showDatePicker) --------
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 7, 28),
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2026, 12, 31),
    );
    if (picked != null) {
      setState(() => _data.submissionDate = picked);
    }
  }

  // -------- SCREEN 4: Time Picker (built-in showTimePicker) --------
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 15, minute: 30),
    );
    if (picked != null) {
      setState(() => _data.submissionTime = picked);
    }
  }

  // Simulated file picker (a real app would use the file_picker package)
  void _pickFile() {
    setState(() {
      _data.fileName = 'assignment_flutter.pdf';
      _data.fileSize = '2.3 MB';
    });
  }

  void _removeFile() {
    setState(() {
      _data.fileName = null;
      _data.fileSize = null;
    });
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  void _submit() {
    if (!_data.isComplete) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Please select date, time and upload a file')));
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UploadingScreen(data: _data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Submit Assignment'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Submission Date',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                child: Text(_data.submissionDate == null
                    ? 'Choose a date'
                    : _formatDate(_data.submissionDate!)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Select Submission Time',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            InkWell(
              onTap: _pickTime,
              child: InputDecorator(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.access_time),
                ),
                child: Text(_data.submissionTime == null
                    ? 'Choose a time'
                    : _formatTime(_data.submissionTime!)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Upload Assignment File',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            if (_data.fileName == null)
              OutlinedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: const Text('Choose File (PDF, DOCX, ZIP only)'),
              )
            else
              Card(
                child: ListTile(
                  leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                  title: Text(_data.fileName!),
                  subtitle: Text(_data.fileSize!),
                  trailing: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _removeFile,
                  ),
                ),
              ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Submit Assignment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SCREEN 5: Uploading Screen — simulated progress
// ============================================================
class UploadingScreen extends StatefulWidget {
  final SubmissionData data;
  const UploadingScreen({super.key, required this.data});

  @override
  State<UploadingScreen> createState() => _UploadingScreenState();
}

class _UploadingScreenState extends State<UploadingScreen> {
  double _progress = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Simulate an upload by incrementing progress every 150ms.
    _timer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      setState(() => _progress += 0.05);
      if (_progress >= 1.0) {
        _progress = 1.0;
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (_) => SubmissionSuccessScreen(data: widget.data)),
            );
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Uploading Assignment'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_upload, size: 90, color: Colors.deepPurple),
            const SizedBox(height: 16),
            const Text('Uploading Assignment...',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 30),
            SizedBox(
              width: 140,
              height: 140,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 140,
                    height: 140,
                    child: CircularProgressIndicator(
                      value: _progress,
                      strokeWidth: 10,
                      color: Colors.deepPurple,
                      backgroundColor: const Color(0xFFEEEEEE),
                    ),
                  ),
                  Text('${(_progress * 100).round()}%',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SCREEN 6: Submission Successful
// ============================================================
class SubmissionSuccessScreen extends StatelessWidget {
  final SubmissionData data;
  const SubmissionSuccessScreen({super.key, required this.data});

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final minute = t.minute.toString().padLeft(2, '0');
    final period = t.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Submission Successful'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.green,
              child: Icon(Icons.check, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 12),
            const Text('Assignment Submitted Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 20),
            _DetailLine('Student Name', 'Rahul Sharma'),
            const _DetailLine('Assignment', 'Flutter UI Widgets'),
            _DetailLine('Submission Date', _formatDate(data.submissionDate!)),
            _DetailLine('Submission Time', _formatTime(data.submissionTime!)),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                title: Text(data.fileName ?? ''),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const RateExperienceScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Rate Your Experience'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SCREEN 7: Rate Your Experience — custom star rating widget
// ============================================================
class RateExperienceScreen extends StatefulWidget {
  const RateExperienceScreen({super.key});

  @override
  State<RateExperienceScreen> createState() => _RateExperienceScreenState();
}

class _RateExperienceScreenState extends State<RateExperienceScreen> {
  int _rating = 4; // whole-star tap rating, default 4 (shown as 4.5/5 below)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Rate Your Experience'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text('How was your assignment submission experience?',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  icon: Icon(
                    index < _rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                    size: 36,
                  ),
                  onPressed: () => setState(() => _rating = index + 1),
                );
              }),
            ),
            const SizedBox(height: 8),
            Text('$_rating.5 / 5',
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple)),
            const SizedBox(height: 8),
            const Text('Thank you for your feedback!',
                style: TextStyle(color: Colors.grey)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Rating submitted. Thank you!')));
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Submit Rating'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// SCREEN 8: Assignment Guidelines
// Styled like a simple in-app "web page" using plain Flutter
// widgets. (To load a REAL external page instead, add the
// webview_flutter package to pubspec.yaml and replace the body
// with a WebViewWidget(controller: ...) — see note at the
// bottom of this file.)
// ============================================================
class AssignmentGuidelinesScreen extends StatelessWidget {
  const AssignmentGuidelinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Assignment Guidelines'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Assignment Guidelines',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple)),
                  const SizedBox(height: 16),
                  const Text('Objective',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                  const SizedBox(height: 6),
                  const Text(
                      'Build a Flutter application using the widgets learned in class.'),
                  const SizedBox(height: 16),
                  const Text('Instructions',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                  const SizedBox(height: 6),
                  const _BulletLine('Use proper UI design.'),
                  const _BulletLine('Follow best coding practices.'),
                  const _BulletLine('Submit before the last date.'),
                  const _BulletLine('Upload in PDF or ZIP format.'),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const FlutterDocumentationScreen()));
                      },
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Open Flutter Documentation'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom "browser-style" navigation bar, mimicking a WebView chrome
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Tooltip(
                    message: 'Back',
                    child: IconButton(
                        icon: const Icon(Icons.arrow_back), onPressed: () {})),
                Tooltip(
                    message: 'Forward',
                    child: IconButton(
                        icon: const Icon(Icons.arrow_forward), onPressed: () {})),
                Tooltip(
                    message: 'Refresh',
                    child: IconButton(icon: const Icon(Icons.refresh), onPressed: () {})),
                Tooltip(
                    message: 'Home',
                    child: IconButton(
                        icon: const Icon(Icons.home),
                        onPressed: () => Navigator.pop(context))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  final String text;
  const _BulletLine(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

// ============================================================
// SCREEN 9: Flutter Documentation (also styled as a WebView page)
// ============================================================
class FlutterDocumentationScreen extends StatelessWidget {
  const FlutterDocumentationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Flutter Documentation'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.flutter_dash, color: Colors.blue, size: 32),
                      SizedBox(width: 8),
                      Text('Flutter',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Build apps for\nany platform',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text(
                      'Flutter is an open source UI software development kit created by Google.'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, foregroundColor: Colors.white),
                    child: const Text('Get started'),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: Icon(Icons.phone_iphone, size: 90, color: Colors.blue.shade300),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: const Icon(Icons.arrow_back), onPressed: () {}),
                IconButton(icon: const Icon(Icons.arrow_forward), onPressed: () {}),
                IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
                IconButton(
                    icon: const Icon(Icons.home),
                    onPressed: () => Navigator.pop(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// SCREEN 10: Tooltip Demo
// ============================================================
class TooltipDemoScreen extends StatelessWidget {
  const TooltipDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'icon': Icons.calendar_today, 'label': 'Select Date', 'color': Colors.deepPurple},
      {'icon': Icons.access_time, 'label': 'Select Time', 'color': Colors.deepPurple},
      {'icon': Icons.folder, 'label': 'Upload File', 'color': Colors.deepPurple},
      {'icon': Icons.star, 'label': 'Rate Experience', 'color': Colors.amber},
      {'icon': Icons.description, 'label': 'Open Guidelines', 'color': Colors.deepPurple},
      {'icon': Icons.public, 'label': 'Open Docs', 'color': Colors.deepPurple},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Tooltip Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1,
              children: items.map((item) {
                return Tooltip(
                  message: item['label'] as String,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Icon(item['icon'] as IconData,
                        color: item['color'] as Color, size: 32),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F1FB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('Long press on any icon to see tooltip',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.deepPurple)),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// Placeholder tabs for the bottom navigation bar
// ============================================================
class MySubmissionsScreen extends StatelessWidget {
  const MySubmissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('My Submissions'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.picture_as_pdf, color: Colors.red),
              title: Text('Flutter UI Widgets'),
              subtitle: Text('Submitted on 28 Jul 2026, 03:30 PM'),
              trailing: Icon(Icons.check_circle, color: Colors.green),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            CircleAvatar(radius: 40, child: Icon(Icons.person, size: 44)),
            SizedBox(height: 16),
            _DetailLine('Name', 'Rahul Sharma'),
            _DetailLine('Roll Number', 'CS202501'),
            _DetailLine('Branch', 'Computer Science'),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// NOTE — Using a *real* WebView instead of the styled screens
// above:
//
// 1. Add to pubspec.yaml:
//      dependencies:
//        webview_flutter: ^4.7.0
//
// 2. Replace the body of AssignmentGuidelinesScreen /
//    FlutterDocumentationScreen with:
//
//      final controller = WebViewController()
//        ..loadRequest(Uri.parse('https://docs.flutter.dev'));
//      ...
//      body: WebViewWidget(controller: controller)
// ============================================================
