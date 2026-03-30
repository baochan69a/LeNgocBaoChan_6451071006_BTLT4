import 'package:flutter/material.dart';
import '../widget/custom_input.dart';
import '../widget/custom_button.dart';
import '../utils/validator.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool isChecked = false;
  bool isValid = false;
  bool hidePass = true;

  void validateForm() {
    setState(() {
      isValid =
          _formKey.currentState?.validate() == true &&
          isChecked &&
          nameCtrl.text.isNotEmpty &&
          emailCtrl.text.isNotEmpty &&
          passCtrl.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// 🔥 APPBAR (TIÊU ĐỀ Ở ĐÂY)
      appBar: AppBar(
        title: Text("Đăng Ký Tài Khoản", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: validateForm,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text("Đã có tài khoản? Đăng nhập"),
              ),

              SizedBox(height: 10),

              CircleAvatar(
                radius: 35,
                backgroundColor: Colors.teal,
                child: Icon(Icons.person, color: Colors.white),
              ),

              SizedBox(height: 8),
              Text("Account Circle"),
              SizedBox(height: 20),

              CustomInput(
                label: "Họ và tên",
                hint: "Nguyen Van A",
                controller: nameCtrl,
                validator: Validator.required,
                suffix: Icon(Icons.check, color: Colors.green),
              ),

              SizedBox(height: 15),

              CustomInput(
                label: "Email",
                hint: "example@domain.com",
                controller: emailCtrl,
                validator: Validator.email,
                suffix: Icon(Icons.check, color: Colors.green),
              ),

              SizedBox(height: 15),

              CustomInput(
                label: "Mật khẩu",
                controller: passCtrl,
                obscureText: hidePass,
                validator: Validator.password,
                suffix: IconButton(
                  icon: Icon(
                    hidePass ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePass = !hidePass;
                    });
                  },
                ),
              ),

              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (v) {
                      setState(() {
                        isChecked = v!;
                      });
                      validateForm();
                    },
                  ),
                  Expanded(
                    child: Text("Tôi đồng ý với các Điều khoản & Chính sách"),
                  ),
                ],
              ),

              SizedBox(height: 20),

              CustomButton(
                text: "Đăng Ký",
                onPressed: isValid
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Đăng ký thành công")),
                        );
                      }
                    : null,
              ),

              SizedBox(height: 20),

              Text("6451071006"),
            ],
          ),
        ),
      ),
    );
  }
}
