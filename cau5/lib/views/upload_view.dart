import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../models/profile_model.dart';

class UploadView extends StatefulWidget {
  const UploadView({super.key});

  @override
  State<UploadView> createState() => _UploadViewState();
}

class _UploadViewState extends State<UploadView> {
  final _formKey = GlobalKey<FormState>();
  final ProfileModel _profile = ProfileModel();
  bool _showFileError = false;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        _profile.fileName = result.files.single.name;
        _showFileError = false;
      });
    }
  }

  void _submit() {
    bool isFormValid = _formKey.currentState!.validate();

    if (_profile.fileName == null) {
      setState(() {
        _showFileError = true;
      });
      isFormValid = false;
    } else {
      setState(() {
        _showFileError = false;
      });
    }

    if (isFormValid) {
      _formKey.currentState!.save();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('Bài 5: Form upload hồ sơ'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Họ và tên',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                ),
                onSaved: (value) => _profile.name = value ?? '',
              ),
              const SizedBox(height: 20),

              const Text(
                'Email',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Hint Email',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 15,
                  ),
                ),
                onSaved: (value) => _profile.email = value ?? '',
              ),
              const SizedBox(height: 20),

              const Text(
                'File Picker',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Text('CV (Định dạng: PDF, DOCX)'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _showFileError ? Colors.red : Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: _pickFile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.black,
                        elevation: 0,
                      ),
                      child: const Text('Chọn Tệp CV'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Row(
                        children: [
                          if (_profile.fileName != null)
                            const Icon(
                              Icons.picture_as_pdf,
                              color: Colors.red,
                              size: 20,
                            ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              _profile.fileName ?? '',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_showFileError)
                const Padding(
                  padding: EdgeInsets.only(top: 8.0),
                  child: Text(
                    'Vui lòng upload CV của bạn!',
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Checkbox(
                    value: _profile.isConfirmed,
                    onChanged: (value) {
                      setState(() {
                        _profile.isConfirmed = value ?? false;
                      });
                    },
                  ),
                  const Text('Tôi xác nhận thông tin là chính xác.'),
                ],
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
                    'Nộp Hồ Sơ',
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
