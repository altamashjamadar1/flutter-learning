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
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white, // white background
        inputDecorationTheme: InputDecorationTheme(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue.shade400, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          labelStyle: const TextStyle(color: Colors.black),
        ),
      ),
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
  final TextEditingController _servicesController = TextEditingController();
  final TextEditingController _organizerController = TextEditingController();

  String? _campType;
  DateTime? _startDate;
  DateTime? _endDate;
  TimeOfDay? _selectedTime;

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        _endDate = null;
      });
    }
  }

  Future<void> _pickEndDate() async {
    if (_startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a start date first.")),
      );
      return;
    }
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate!,
      firstDate: _startDate!,
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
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
      print("Objective: ${_servicesController.text}");
      print("Start Date: $_startDate");
      print("End Date: $_endDate");
      print("Time: $_selectedTime");
      print("Location: ${_locationController.text}");
      print("Organizer: ${_organizerController.text}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Schedule Camp"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _campNameController,
                decoration: const InputDecoration(labelText: "Camp Name"),
                validator: (v) => v!.isEmpty ? "Enter camp name" : null,
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: _campType,
                decoration: const InputDecoration(labelText: "Camp Type"),
                items: ["Medical", "Training", "Awareness", "Other"]
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _campType = v),
                validator: (v) => v == null ? "Select a camp type" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _servicesController,
                decoration: const InputDecoration(labelText: "Services"),
                validator: (v) => v!.isEmpty ? "Enter services" : null,
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: _pickStartDate,
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: "Start Date"),
                  child: Text(
                    _startDate == null
                        ? "Select Start Date"
                        : "${_startDate!.day}/${_startDate!.month}/${_startDate!.year}",
                  ),
                ),
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: _pickEndDate,
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: "End Date"),
                  child: Text(
                    _endDate == null
                        ? "Select End Date"
                        : "${_endDate!.day}/${_endDate!.month}/${_endDate!.year}",
                  ),
                ),
              ),
              const SizedBox(height: 12),

              InkWell(
                onTap: _pickTime,
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: "Camp Time"),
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
                decoration: const InputDecoration(labelText: "Location"),
                validator: (v) => v!.isEmpty ? "Enter location" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _organizerController,
                decoration: const InputDecoration(
                  labelText: "Organizer / Institution Name",
                ),
                validator: (v) => v!.isEmpty ? "Enter organizer name" : null,
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 16, color: Colors.white),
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
