import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../widgets/section_title.dart';

class PersonalFormView extends StatefulWidget {
  const PersonalFormView({super.key});

  @override
  State<PersonalFormView> createState() => _PersonalFormViewState();
}

class _PersonalFormViewState extends State<PersonalFormView> {
  final _formKey = GlobalKey<FormState>();
  final UserProfile _user = UserProfile();

  final List<String> _genderOptions = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalOptions = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lưu thông tin thành công!')),
      );
      print(
        "Tên: ${_user.name}, Tuổi: ${_user.age}, Giới tính: ${_user.gender}, "
        "Tình trạng: ${_user.maritalStatus}, Thu nhập: ${_user.income} tr",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'Họ và tên'),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: 'Nhập tên của bạn',
                  isDense: true,
                ),
                onSaved: (value) => _user.name = value ?? '',
              ),

              const SectionTitle(title: 'Tuổi'),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Nhập tuổi của bạn',
                  isDense: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tuổi';
                  }
                  final int? age = int.tryParse(value);
                  if (age == null || age <= 0) {
                    return 'Tuổi phải > 0';
                  }
                  return null;
                },
                onSaved: (value) => _user.age = value ?? '',
              ),

              const SectionTitle(title: 'Giới tính'),
              DropdownButtonFormField<String>(
                value: _user.gender,
                decoration: const InputDecoration(isDense: true),
                items: _genderOptions.map((String gender) {
                  return DropdownMenuItem<String>(
                    value: gender,
                    child: Text(gender),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _user.gender = newValue!;
                  });
                },
              ),

              const SectionTitle(title: 'Tình trạng hôn nhân'),
              ..._maritalOptions.map(
                (option) => RadioListTile<String>(
                  title: Text(option),
                  value: option,
                  groupValue: _user.maritalStatus,
                  activeColor: Colors.black,
                  contentPadding: EdgeInsets.zero,
                  visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity,
                  ),
                  onChanged: (newValue) {
                    setState(() {
                      _user.maritalStatus = newValue!;
                    });
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SectionTitle(title: 'Mức thu nhập'),
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Mức: ${_user.income.toInt()} tr VND',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              Slider(
                value: _user.income,
                min: 0,
                max: 30,
                divisions: 30,
                activeColor: Colors.black,
                inactiveColor: Colors.grey.shade400,
                onChanged: (newValue) {
                  setState(() {
                    _user.income = newValue;
                  });
                },
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('0\ntr VND', textAlign: TextAlign.center),
                    Text('10\ntr VND', textAlign: TextAlign.center),
                    Text('20\ntr VND', textAlign: TextAlign.center),
                    Text('30\ntr VND', textAlign: TextAlign.center),
                  ],
                ),
              ),
              const SizedBox(height: 80),

              Text('6451071006'),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: _saveForm,
        child: const Icon(Icons.save),
      ),
    );
  }
}
