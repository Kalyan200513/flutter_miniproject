import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const InputScreen(),
    );
  }
}

// --- SCREEN 1: THE INPUT PAGE ---
class InputScreen extends StatefulWidget {
  const InputScreen({super.key});
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController nameController = TextEditingController();
  String userRole = 'Student'; // For Radio Button
  bool isAgreed = false;       // For Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Project: User Info')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 1. TEXTFIELD
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            
            // 2. RADIO BUTTONS
            const Text("Select Role:", style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(
              title: const Text("Student"),
              value: "Student",
              groupValue: userRole,
              onChanged: (val) => setState(() => userRole = val.toString()),
            ),
            RadioListTile(
              title: const Text("Mentor"),
              value: "Mentor",
              groupValue: userRole,
              onChanged: (val) => setState(() => userRole = val.toString()),
            ),

            // 3. CHECKBOX
            CheckboxListTile(
              title: const Text("Accept Terms & Conditions"),
              value: isAgreed,
              onChanged: (val) => setState(() => isAgreed = val!),
            ),

            const SizedBox(height: 20),

            // 4. BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50)),
              onPressed: () {
                if (isAgreed && nameController.text.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultScreen(
                        name: nameController.text,
                        role: userRole,
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter name and accept terms!")),
                  );
                }
              },
              child: const Text('Generate Output'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: THE OUTPUT PAGE ---
class ResultScreen extends StatelessWidget {
  final String name;
  final String role;

  const ResultScreen({super.key, required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Submission Result')),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Welcome, $name!', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Your selected role is: $role', style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}