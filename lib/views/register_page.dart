import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nxl_task/core/themes/color_scheme.dart';
import 'package:nxl_task/core/utils/validators.dart';
import 'package:nxl_task/core/widgets/buttons/custombutton.dart';
import 'package:nxl_task/core/widgets/inputfield/customtextfield.dart';
import 'package:nxl_task/providers/auth_provider.dart';
import 'package:nxl_task/views/login_page.dart';

class RegisterPage extends ConsumerWidget {
  RegisterPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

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
          MaterialPageRoute(builder: (_) => LoginPage()),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomEditTextField(
                  hintText: 'Enter Name',
                  labelText: 'Name',
                  controller: nameCtrl,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Name is required' : null,
                ),
                const SizedBox(height: 12),

                CustomEditTextField(
                  hintText: 'Enter Email',
                  labelText: 'Email',
                  controller: emailCtrl,
                  validator: Validators.email,
                ),
                const SizedBox(height: 12),

                CustomEditTextField(
                  hintText: 'Enter Password',
                  labelText: 'Password',
                  controller: passCtrl,
                  obscureText: true,
                  showToggleIcon: true,
                  validator: Validators.password,
                ),
                const SizedBox(height: 12),

                CustomEditTextField(
                  hintText: 'Confirm Password',
                  labelText: 'Confirm Password',
                  controller: confirmCtrl,
                  obscureText: true,
                  showToggleIcon: true,
                  validator: (v) =>
                      v != passCtrl.text ? 'Passwords do not match' : null,
                ),
                const SizedBox(height: 24),

                CustomButton(
                  text: state.isLoading ? 'Registering...' : 'Register',
                  onPressed: state.isLoading
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            ref.read(authProvider.notifier).register(
                                  nameCtrl.text.trim(),
                                  emailCtrl.text.trim(),
                                  passCtrl.text.trim(),
                                );
                          }
                        },
                  isEnabled: !state.isLoading,
                  color: AppColors.primaryColor,
                  textColor: AppColors.white,
                  defaultFontSize: 16,
                  widePortraitFontSize: 14,
                  borderRadius: 12,
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                  child: const Text(
                    "Back to Login",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
