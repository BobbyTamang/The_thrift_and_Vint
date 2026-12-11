import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;
  bool _agreed = false;
  bool _showAgreeError = false;

  void _signUp() {
    final valid = _form.currentState!.validate();
    setState(() => _showAgreeError = !_agreed);
    if (!valid || !_agreed) return;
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
                      // Link to login
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Already part of the circle?'),
                          GestureDetector(
                            onTap: () => Navigator.pushReplacementNamed(
                                context, Routes.login),
                            child: const Text(
                              'Log in →',
                              style: TextStyle(color: AppColors.rust),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const WelcomeLabel(),
                      const SizedBox(height: 24),

                      // Social buttons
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

                      // Fields
                      const FieldLabel('Full name'),
                      AuthField(
                        controller: _name,
                        hint: 'Your full name',
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Name is required'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      const FieldLabel('Email address'),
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
                        hint: 'Create a password',
                        obscure: _hide,
                        validator: (v) => (v == null || v.length < 8)
                            ? 'At least 8 characters'
                            : null,
                        suffix: IconButton(
                          icon: Icon(
                            _hide
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.muted,
                          ),
                          onPressed: () => setState(() => _hide = !_hide),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('At least 8 characters.',
                          style: TextStyle(fontSize: 13)),
                      const SizedBox(height: 20),

                      // Terms checkbox
                      Row(
                        children: [
                          Checkbox(
                            value: _agreed,
                            activeColor: AppColors.orange,
                            onChanged: (v) => setState(() {
                              _agreed = v!;
                              _showAgreeError = false;
                            }),
                          ),
                          const Expanded(
                            child: Text('I agree to the Terms and Privacy Policy.'),
                          ),
                        ],
                      ),
                      if (_showAgreeError)
                        const Text(
                          'Please accept the terms to continue',
                          style: TextStyle(color: AppColors.error, fontSize: 12),
                        ),
                      const SizedBox(height: 24),

                      PrimaryButton(
                        label: 'Create my account →',
                        onPressed: _signUp,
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