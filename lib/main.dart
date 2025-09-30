import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Camp Scheduler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SimpleCampForm(),
    );
  }
}

class SimpleCampForm extends StatefulWidget {
  const SimpleCampForm({super.key});

  @override
  State<SimpleCampForm> createState() => _SimpleCampFormState();
}

class _SimpleCampFormState extends State<SimpleCampForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _campNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _objectiveController = TextEditingController();
  final TextEditingController _organizerController = TextEditingController();

  String? _campType;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camp Scheduled Successfully!")),
      );

      print("Camp Name: ${_campNameController.text}");
      print("Camp Type: $_campType");
      print("Objective: ${_objectiveController.text}");
      print("Date: $_selectedDate");
      print("Time: $_selectedTime");

      print("Location: ${_locationController.text}");
      print("Organizer: ${_organizerController.text}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Schedule Camp")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Camp Name
              TextFormField(
                controller: _campNameController,
                decoration: const InputDecoration(
                  labelText: "Camp Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? "Enter camp name" : null,
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: _campType,
                decoration: const InputDecoration(
                  labelText: "Camp Type",
                  border: OutlineInputBorder(),
                ),
                items: ["Medical", "Training", "Awareness", "Other"]
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _campType = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Select a camp type" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _objectiveController,
                decoration: const InputDecoration(
                  labelText: "Objective",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? "Enter objective" : null,
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Camp Date",
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    _selectedDate == null
                        ? "Select Date"
                        : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                  ),
                ),
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: _pickTime,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Camp Time",
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    _selectedTime == null
                        ? "Select Time"
                        : _selectedTime!.format(context),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: "Location",
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? "Enter location" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _organizerController,
                decoration: const InputDecoration(
                  labelText: "Organizer / Institution Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter organizer name" : null,
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _submitForm,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
