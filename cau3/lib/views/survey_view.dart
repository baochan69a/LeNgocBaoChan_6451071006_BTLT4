import 'package:flutter/material.dart';
import '../models/survey_model.dart';

class SurveyView extends StatefulWidget {
  const SurveyView({super.key});

  @override
  State<SurveyView> createState() => _SurveyViewState();
}

class _SurveyViewState extends State<SurveyView> {
  final SurveyModel _survey = SurveyModel();
  bool _showError = false;

  void _submit() {
    if (!_survey.interests.values.any((element) => element)) {
      setState(() {
        _showError = true;
      });
    } else {
      setState(() {
        _showError = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Survey'), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SỞ THÍCH (INTERESTS)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              title: const Text('Phim ảnh (Movies)'),
              secondary: const Icon(Icons.movie),
              value: _survey.interests['Phim ảnh (Movies)'],
              onChanged: (val) =>
                  setState(() => _survey.interests['Phim ảnh (Movies)'] = val!),
              controlAffinity: ListTileControlAffinity.trailing,
            ),
            CheckboxListTile(
              title: const Text('Thể thao (Sports)'),
              secondary: const Icon(Icons.sports_basketball),
              value: _survey.interests['Thể thao (Sports)'],
              onChanged: (val) =>
                  setState(() => _survey.interests['Thể thao (Sports)'] = val!),
              controlAffinity: ListTileControlAffinity.trailing,
            ),
            CheckboxListTile(
              title: const Text('Âm nhạc (Music)'),
              secondary: const Icon(Icons.music_note),
              value: _survey.interests['Âm nhạc (Music)'],
              onChanged: (val) =>
                  setState(() => _survey.interests['Âm nhạc (Music)'] = val!),
              controlAffinity: ListTileControlAffinity.trailing,
            ),
            CheckboxListTile(
              title: const Text('Du lịch (Travel)'),
              secondary: const Icon(Icons.card_travel),
              value: _survey.interests['Du lịch (Travel)'],
              onChanged: (val) =>
                  setState(() => _survey.interests['Du lịch (Travel)'] = val!),
              controlAffinity: ListTileControlAffinity.trailing,
            ),

            const SizedBox(height: 16),
            const Text(
              'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            RadioListTile<String>(
              title: const Text('Hài lòng (Satisfied)'),
              secondary: const Icon(Icons.sentiment_satisfied),
              value: 'Hài lòng (Satisfied)',
              groupValue: _survey.satisfaction,
              onChanged: (val) => setState(() => _survey.satisfaction = val!),
            ),
            RadioListTile<String>(
              title: const Text('Bình thường (Neutral)'),
              secondary: const Icon(Icons.sentiment_neutral),
              value: 'Bình thường (Neutral)',
              groupValue: _survey.satisfaction,
              onChanged: (val) => setState(() => _survey.satisfaction = val!),
            ),
            RadioListTile<String>(
              title: const Text('Chưa hài lòng (Unsatisfied)'),
              secondary: const Icon(Icons.sentiment_dissatisfied),
              value: 'Chưa hài lòng (Unsatisfied)',
              groupValue: _survey.satisfaction,
              onChanged: (val) => setState(() => _survey.satisfaction = val!),
            ),

            if (_showError)
              Container(
                padding: const EdgeInsets.all(8),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error, color: Colors.red),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Validate',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Bạn phải chọn ít nhất 1 sở thích',
                          style: TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                '6451071006',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'GHI CHÚ THÊM (ADDITIONAL NOTES)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Ghi chú thêm...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              onChanged: (val) => _survey.notes = val,
            ),

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text('Gửi Khảo Sát'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
