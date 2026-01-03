import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nxl_task/core/themes/color_scheme.dart';
import 'package:nxl_task/core/utils/validators.dart';
import 'package:nxl_task/core/widgets/buttons/custombutton.dart';
import 'package:nxl_task/core/widgets/inputfield/customtextfield.dart';
import 'package:nxl_task/providers/auth_provider.dart';
import 'package:nxl_task/views/home_page.dart';
import 'package:nxl_task/views/register_page.dart';

class LoginPage extends ConsumerWidget {
  final _formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
  if (next.error != null && previous?.error != next.error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(next.error!),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
  if (next.user != null) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomePage()),
    );
  }
});


    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                
                CustomEditTextField(
                  hintText: 'Enter Email',
                  isRequired: false,
                  labelText: 'Email',
                  controller: emailCtrl,
                  validator: Validators.email,
                ),
                CustomEditTextField(
                  hintText: 'Enter Password',
                  isRequired: false,
                  obscureText: true,
                  showToggleIcon: true,
                  labelText: 'Password',
                  controller: passCtrl,
                  validator: Validators.password,
                ),
                Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text("Forgot Password?"),
                  ),
                ),
                const SizedBox(height: 20),
                // if (state.error != null)
                //   Text(state.error!, style: const TextStyle(color: Colors.red)),
               
                CustomButton(
                  text: 'Login',
                  onPressed: state.isLoading
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            ref.read(authProvider.notifier).login(
                                  emailCtrl.text,
                                  passCtrl.text,
                                );
                                
                          }
                        },
                  isEnabled: true,
                  color: AppColors.primaryColor,
                  textColor: AppColors.white,
                  defaultFontSize: 16,
                  widePortraitFontSize: 14,
                  borderRadius: 12,
                ),
                
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RegisterPage()),
                    );
                  },
                  child: const Text("Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
