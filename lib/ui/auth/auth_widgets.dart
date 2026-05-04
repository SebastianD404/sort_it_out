import 'dart:math';
import 'package:flutter/material.dart';
import 'auth_theme.dart';

/// Decorative floating leaves background.
class FloatingLeavesBackground extends StatelessWidget {
  const FloatingLeavesBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: List.generate(12, (i) {
          final size = 16.0 + (i % 3) * 8;
          return Positioned(
            top: ((i * 37) % 100) * MediaQuery.of(context).size.height / 100,
            left: ((i * 53) % 100) * MediaQuery.of(context).size.width / 100,
            child: Transform.rotate(
              angle: (i * 47) * pi / 180,
              child: Icon(
                Icons.eco,
                size: size,
                color: const Color.fromRGBO(46, 139, 87, 0.18),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Tab switcher used at the top of the auth card.
class AuthTabs extends StatelessWidget {
  final bool isLoginActive;
  final VoidCallback onLoginTap;
  final VoidCallback onRegisterTap;

  const AuthTabs({
    super.key,
    required this.isLoginActive,
    required this.onLoginTap,
    required this.onRegisterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AuthTheme.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _tab('Login', isLoginActive, onLoginTap),
          _tab('Register', !isLoginActive, onRegisterTap),
        ],
      ),
    );
  }

  Widget _tab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? AuthTheme.card : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: const Color.fromRGBO(0, 0, 0, 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: active ? AuthTheme.textPrimary : AuthTheme.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

/// Text field with floating label, leading icon and optional password toggle.
class AuthField extends StatefulWidget {
  final String label;
  final IconData icon;
  final String? hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const AuthField({
    super.key,
    required this.label,
    required this.icon,
    this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
  });

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _obscure = true;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focus.hasFocus;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AuthTheme.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: focused ? AuthTheme.primary : AuthTheme.border,
              width: focused ? 1.5 : 1,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Icon(
                widget.icon,
                size: 20,
                color: focused ? AuthTheme.primary : AuthTheme.textMuted,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  focusNode: _focus,
                  controller: widget.controller,
                  obscureText: widget.isPassword && _obscure,
                  keyboardType: widget.keyboardType,
                  validator: widget.validator,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AuthTheme.textPrimary,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: widget.hint,
                    hintStyle: const TextStyle(
                      color: AuthTheme.textMuted,
                      fontSize: 14,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              if (widget.isPassword)
                GestureDetector(
                  onTap: () => setState(() => _obscure = !_obscure),
                  child: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                    size: 20,
                    color: AuthTheme.textMuted,
                  ),
                ),
            ],
          ),
        ),
        Positioned(
          top: -8,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            color: AuthTheme.card,
            child: Text(
              widget.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: focused ? AuthTheme.primary : AuthTheme.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Gradient primary action button.
class AuthPrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;

  const AuthPrimaryButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          gradient: AuthTheme.primaryGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color.fromRGBO(46, 139, 87, 0.35),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) Icon(icon, color: Colors.white, size: 18),
            if (icon != null) const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card shell with logo + heading + tabs + content.
class AuthScaffold extends StatelessWidget {
  final bool isLoginActive;
  final VoidCallback onLoginTap;
  final VoidCallback onRegisterTap;
  final Widget child;

  const AuthScaffold({
    super.key,
    required this.isLoginActive,
    required this.onLoginTap,
    required this.onRegisterTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AuthTheme.ecoGradient),
        child: Stack(
          children: [
            const FloatingLeavesBackground(),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 420),
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(255, 255, 255, 0.95),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: AuthTheme.cardShadow,
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(46, 139, 87, 0.10),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.eco,
                            color: AuthTheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Sortit Out',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AuthTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Sign in to sync your progress and\ncompete on leaderboards.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AuthTheme.textMuted,
                          ),
                        ),
                        const SizedBox(height: 24),
                        AuthTabs(
                          isLoginActive: isLoginActive,
                          onLoginTap: onLoginTap,
                          onRegisterTap: onRegisterTap,
                        ),
                        const SizedBox(height: 24),
                        child,
                        const SizedBox(height: 20),
                        const Text(
                          'Eco Puzzle · v1.0',
                          style: TextStyle(
                            fontSize: 11,
                            color: AuthTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
