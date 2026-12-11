import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;
  bool _remember = false;

  void _logIn() {
    if (!_form.currentState!.validate()) return;
    Navigator.pushNamedAndRemoveUntil(context, Routes.dashboard, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: BrandTitle(),
              ),
              const HeroImage(),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _form,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const WelcomeLabel(),
                      const SizedBox(height: 24),
                      SocialButton(
                        label: 'Sign in with Google',
                        icon: const GoogleIcon(),
                        onPressed: () {},
                      ),
                      const SizedBox(height: 16),
                      SocialButton(
                        label: 'Sign in with Facebook',
                        icon: const FacebookIcon(),
                        onPressed: () {},
                      ),
                      const SizedBox(height: 24),
                      const OrDivider(),
                      const SizedBox(height: 24),
                      const FieldLabel('Email Address'),
                      AuthField(
                        controller: _email,
                        hint: 'you@example.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => (v == null || !v.contains('@'))
                            ? 'Enter a valid email'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      const FieldLabel('Password'),
                      AuthField(
                        controller: _password,
                        hint: 'Enter your password',
                        obscure: _hide,
                        validator: (v) => (v == null || v.isEmpty)
                            ? 'Password is required'
                            : null,
                        suffix: IconButton(
                          icon: Icon(
                            _hide ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: AppColors.muted,
                          ),
                          onPressed: () => setState(() => _hide = !_hide),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Checkbox(
                            value: _remember,
                            activeColor: AppColors.orange,
                            onChanged: (v) => setState(() => _remember = v!),
                          ),
                          const Text('Remember me'),
                          const Spacer(),
                          const Text(
                            'Forgot Password ?',
                            style: TextStyle(color: AppColors.error),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(label: 'Log in  →', onPressed: _logIn),
                      Center(
                        child: TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, Routes.signup),
                          child: const Text(
                            'Create a Account?',
                            style: TextStyle(color: AppColors.orange),
                          ),
                        ),
                      ),
                    ],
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