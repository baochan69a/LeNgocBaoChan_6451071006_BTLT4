import 'package:flutter/material.dart';
import '../models/appointment_model.dart';

class AppointmentView extends StatefulWidget {
  const AppointmentView({super.key});

  @override
  State<AppointmentView> createState() => _AppointmentViewState();
}

class _AppointmentViewState extends State<AppointmentView> {
  final _formKey = GlobalKey<FormState>();
  final AppointmentModel _appointment = AppointmentModel();

  final List<String> _services = [
    'Kiểm tra tổng quát',
    'Dịch vụ 2',
    'Dịch vụ 3',
  ];

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _appointment.date = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _appointment.time = picked;
      });
    }
  }

  void _submit() {
    _formKey.currentState!.validate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ĐẶT LỊCH HẸN',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Chọn ngày',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                readOnly: true,
                onTap: _selectDate,
                decoration: InputDecoration(
                  hintText: _appointment.date == null
                      ? 'Select Date'
                      : '${_appointment.date!.day}/${_appointment.date!.month}/${_appointment.date!.year}',
                  suffixIcon: const Icon(
                    Icons.calendar_today,
                    color: Colors.brown,
                  ),
                  border: const OutlineInputBorder(),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                ),
                validator: (value) {
                  if (_appointment.date == null) return 'Vui lòng chọn ngày';

                  final now = DateTime.now();
                  final today = DateTime(now.year, now.month, now.day);
                  final selected = DateTime(
                    _appointment.date!.year,
                    _appointment.date!.month,
                    _appointment.date!.day,
                  );

                  if (selected.isBefore(today)) {
                    return 'Ngày không hợp lệ (trong quá khứ)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              const Text(
                'Chọn giờ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                readOnly: true,
                onTap: _selectTime,
                decoration: InputDecoration(
                  hintText: _appointment.time == null
                      ? 'Chọn giờ'
                      : _appointment.time!.format(context),
                  suffixIcon: const Icon(Icons.access_time, color: Colors.grey),
                  border: const OutlineInputBorder(),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                ),
                validator: (value) {
                  if (_appointment.time == null) return 'Vui lòng chọn giờ';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              const Text(
                'Chọn dịch vụ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _appointment.service,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                ),
                items: _services.map((String service) {
                  return DropdownMenuItem<String>(
                    value: service,
                    child: Text(service),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _appointment.service = newValue!;
                  });
                },
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text(
                    'Xác nhận Đặt lịch',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              const Center(
                child: Text(
                  '6451071006',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
