import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../data/progress_database.dart';
import '../navigation/app_routes.dart';
import '../../ui/auth/auth_theme.dart';
import '../../ui/auth/auth_widgets.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final ProgressDatabase _db = ProgressDatabase.instance;
  late final Future<void> _dbWarmup;

  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _registerFormKey = GlobalKey<FormState>();

  final TextEditingController _loginIdentifierController =
      TextEditingController();
  final TextEditingController _loginPasswordController =
      TextEditingController();

  final TextEditingController _registerNameController = TextEditingController();
  final TextEditingController _registerEmailController =
      TextEditingController();
  final TextEditingController _registerPasswordController =
      TextEditingController();
  final TextEditingController _registerConfirmPasswordController =
      TextEditingController();
  bool _isLoginActive = true;
  bool _remember = false;

  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  bool _isCheckingSession = true;
  bool _isSubmittingLogin = false;
  bool _isSubmittingRegister = false;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = _showTermsPrivacyDialog;
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = _showTermsPrivacyDialog;
    _dbWarmup = _db.database.then((_) {}).catchError((_) {});
    _bootstrapAuthState();
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    _loginIdentifierController.dispose();
    _loginPasswordController.dispose();
    _registerNameController.dispose();
    _registerEmailController.dispose();
    _registerPasswordController.dispose();
    _registerConfirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _bootstrapAuthState() async {
    try {
      // Database should already be initialized from main.dart, so this should be fast.
      final currentUser = await _db.getCurrentUser().timeout(
        const Duration(seconds: 5),
      );
      
      if (!mounted) {
        return;
      }

      if (currentUser != null) {
        debugPrint(
          'Session restored: ${currentUser.username} (id: ${currentUser.id})',
        );
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
        return;
      }
      
      debugPrint('No active session found. Showing auth screen.');
    } catch (e) {
      debugPrint('Error checking session: $e');
      // If session check fails, allow auth UI to load.
    } finally {
      if (mounted) {
        setState(() {
          _isCheckingSession = false;
        });
      }
    }
  }

  Future<void> _submitLogin() async {
    if (!_loginFormKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmittingLogin = true;
    });

    try {
      await _dbWarmup.timeout(const Duration(seconds: 4));
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSubmittingLogin = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Local storage is not ready. Please restart the app.'),
        ),
      );
      return;
    }

    final String? error = await _db.loginUser(
      identifier: _loginIdentifierController.text,
      password: _loginPasswordController.text,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isSubmittingLogin = false;
    });

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  Future<void> _submitRegister() async {
    if (!_registerFormKey.currentState!.validate()) {
      return;
    }

    if (_registerPasswordController.text !=
        _registerConfirmPasswordController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match.')));
      return;
    }

    setState(() {
      _isSubmittingRegister = true;
    });

    try {
      await _dbWarmup.timeout(const Duration(seconds: 4));
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSubmittingRegister = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Local storage is not ready. Please restart the app.'),
        ),
      );
      return;
    }

    final String? error = await _db.registerUser(
      username: _registerNameController.text,
      email: _registerEmailController.text,
      password: _registerPasswordController.text,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isSubmittingRegister = false;
    });

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  void _submitForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Forgot password flow not configured.')),
    );
  }

  void _showTermsPrivacyDialog() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Terms & Privacy Policy'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Terms of Service',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 8),
                Text(
                  'By using Sortit Out, you agree to use the app respectfully and only for intended gameplay. You are responsible for keeping your login credentials secure. We reserve the right to update these terms at any time, and continued use of the app means you accept the updated terms.',
                ),
                SizedBox(height: 16),
                Text(
                  'Privacy Policy',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 8),
                Text(
                  'Sortit Out only stores local progress and basic account details needed to sign in. We do not share your data with third parties. If you uninstall the app, your local progress may be lost unless synced through the app.',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      isLoginActive: _isLoginActive,
      onLoginTap: () => setState(() => _isLoginActive = true),
      onRegisterTap: () => setState(() => _isLoginActive = false),
      child: Column(
        children: [
          if (_isCheckingSession) ...<Widget>[
            const LinearProgressIndicator(minHeight: 3),
            const SizedBox(height: 14),
          ],
          if (_isLoginActive)
            Form(
              key: _loginFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AuthField(
                    label: 'Email or username',
                    icon: Icons.person_outline,
                    hint: 'username',
                    controller: _loginIdentifierController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your email or username.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  AuthField(
                    label: 'Password',
                    icon: Icons.lock_outline,
                    hint: 'Enter your password',
                    isPassword: true,
                    controller: _loginPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 20,
                            width: 20,
                            child: Checkbox(
                              value: _remember,
                              onChanged: (value) =>
                                  setState(() => _remember = value ?? false),
                              activeColor: AuthTheme.primary,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Remember me',
                            style: TextStyle(
                              fontSize: 12,
                              color: AuthTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: _submitForgotPassword,
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 12,
                            color: AuthTheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  AuthPrimaryButton(
                    label: _isSubmittingLogin ? 'Signing in...' : 'Sign in',
                    icon: Icons.login,
                    onPressed: _isSubmittingLogin ? () {} : _submitLogin,
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: GestureDetector(
                      onTap: () => setState(() => _isLoginActive = false),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          text: 'New here? ',
                          style: TextStyle(
                            fontSize: 12,
                            color: AuthTheme.textMuted,
                          ),
                          children: [
                            TextSpan(
                              text: 'Create an account',
                              style: TextStyle(
                                color: AuthTheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Form(
              key: _registerFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AuthField(
                    label: 'Username',
                    icon: Icons.person_outline,
                    hint: 'username',
                    controller: _registerNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Required';
                      }
                      if (value.trim().length < 3) {
                        return 'Minimum 3 characters.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  AuthField(
                    label: 'Email',
                    icon: Icons.mail_outline,
                    hint: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                    controller: _registerEmailController,
                    validator: (value) {
                      if (value == null || !value.contains('@')) {
                        return 'Enter a valid email.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  AuthField(
                    label: 'Password',
                    icon: Icons.lock_outline,
                    hint: 'At least 8 characters',
                    isPassword: true,
                    controller: _registerPasswordController,
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Min 8 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  AuthField(
                    label: 'Confirm password',
                    icon: Icons.shield_outlined,
                    hint: 'Repeat your password',
                    isPassword: true,
                    controller: _registerConfirmPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm password.';
                      }
                      if (value != _registerPasswordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'By creating an account, you agree to our ',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AuthTheme.textMuted,
                        ),
                        children: [
                          TextSpan(
                            text: 'Terms',
                            style: const TextStyle(
                              color: AuthTheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: _termsRecognizer,
                          ),
                          const TextSpan(
                            text: ' and ',
                            style: TextStyle(
                              color: AuthTheme.textMuted,
                            ),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: const TextStyle(
                              color: AuthTheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                            recognizer: _privacyRecognizer,
                          ),
                          const TextSpan(text: '.'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  AuthPrimaryButton(
                    label: _isSubmittingRegister
                        ? 'Creating account'
                        : 'Create account',
                    onPressed: _isSubmittingRegister ? () {} : _submitRegister,
                  ),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: () => setState(() => _isLoginActive = true),
                    child: RichText(
                      text: const TextSpan(
                        text: 'Already have an account? ',
                        style: TextStyle(
                          fontSize: 12,
                          color: AuthTheme.textMuted,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sign in',
                            style: TextStyle(
                              color: AuthTheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
