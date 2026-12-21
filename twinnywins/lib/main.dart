import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/vybe_navigation.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://pxugyivceqcyzuthwmlv.supabase.co',
    publishableKey: 'sb_secret_O5ET2fmDRjfEjgU9dc8vjw_qwU0Lzey',
  );

  runApp(const TwinnyWinsApp());
}
const bg = Color(0xFF0B0912);
const surface = Color(0xFF191424);
const purple = Color(0xFF9B6DFF);
const muted = Color(0xFFAAA3B8);

class TwinnyWinsApp extends StatelessWidget {
  const TwinnyWinsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VYBE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: Supabase.instance.client.auth.currentSession == null
    ? const WelcomeScreen()
    : const VYBENavigation(),
    );
  }
}

// BRAND LOGO

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 43,
          width: 43,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [purple, Color(0xFF6539C5)]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 10),
        const Text(
          'Twinny',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800),
        ),
        const Text(
          'Wins',
          style: TextStyle(
            fontSize: 23,
            color: purple,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// WELCOME SCREEN

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const SizedBox(height: 35),
              const BrandLogo(),
              const Spacer(),

              Container(
                height: 205,
                width: 205,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      purple.withValues(alpha: 0.35),
                      purple.withValues(alpha: 0.02),
                    ],
                  ),
                ),
                child: Center(
                  child: Container(
                    height: 125,
                    width: 125,
                    decoration: BoxDecoration(
                      color: const Color(0xFF281B3F),
                      borderRadius: BorderRadius.circular(38),
                      border: Border.all(color: purple.withValues(alpha: 0.5)),
                    ),
                    child: const Icon(
                      Icons.bolt_rounded,
                      size: 78,
                      color: purple,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'Small wins.\nBig momentum.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 35,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Build better habits, take on challenges,\nand win together with your friends.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, fontSize: 14, height: 1.7),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen()),
                    );
                  },
                  style: primaryButtonStyle(),
                  child: const Text(
                    'Get started',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('I already have an account'),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'MAKE EVERY DAY COUNT.',
                style: TextStyle(
                  color: muted,
                  fontSize: 10,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// LOGIN SCREEN

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
  if (!formKey.currentState!.validate()) return;

  try {
    final response = await Supabase.instance.client.auth
        .signInWithPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    if (!mounted) return;

    if (response.user != null) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const VYBENavigation(),
        ),
        (route) => false,
      );
    }
  } on AuthException catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error.message)),
    );
  } catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Something went wrong: $error')),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back!',
      subtitle: 'Your next win is waiting for you.',
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AuthLabel('Email address'),
            const SizedBox(height: 9),
            AuthField(
              controller: emailController,
              hint: 'Enter your email',
              icon: Icons.mail_outline_rounded,
              validator: (value) {
                if (value == null || !value.contains('@')) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),

            const SizedBox(height: 22),

            const AuthLabel('Password'),
            const SizedBox(height: 9),
            AuthField(
              controller: passwordController,
              hint: 'Enter your password',
              icon: Icons.lock_outline_rounded,
              obscure: obscurePassword,
              suffix: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: muted,
                ),
              ),
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Password reset coming soon.'),
                    ),
                  );
                },
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(color: purple),
                ),
              ),
            ),

            const SizedBox(height: 20),

            PrimaryButton(text: 'Log in', onPressed: login),

            const SizedBox(height: 25),

            AuthDivider(),

            const SizedBox(height: 20),

            SocialButton(
              text: 'Continue with Google',
              icon: Icons.g_mobiledata_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Google sign-in coming soon.')),
                );
              },
            ),

            const SizedBox(height: 28),

            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: muted),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      );
                    },
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        color: purple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SIGN UP SCREEN

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
Future<void> createAccount() async {
  if (!formKey.currentState!.validate()) return;

  try {
    final response = await Supabase.instance.client.auth.signUp(
      email: emailController.text.trim(),
      password: passwordController.text,
      data: {
        'full_name': nameController.text.trim(),
      },
    );

    if (!mounted) return;

    if (response.session == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Account created! Please check your email to verify it.',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Welcome to VYBE! Account created successfully.'),
        ),
      );
    }
  } on AuthException catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error.message)),
    );
  } catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Something went wrong: $error')),
    );
  }
}
    @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Create your account',
      subtitle: 'Start turning small steps into big wins.',
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AuthLabel('Your name'),
            const SizedBox(height: 9),
            AuthField(
              controller: nameController,
              hint: 'Enter your name',
              icon: Icons.person_outline_rounded,
              validator: (value) {
                if (value == null || value.trim().length < 2) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),

            const SizedBox(height: 19),

            const AuthLabel('Email address'),
            const SizedBox(height: 9),
            AuthField(
              controller: emailController,
              hint: 'Enter your email',
              icon: Icons.mail_outline_rounded,
              validator: (value) {
                if (value == null || !value.contains('@')) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),

            const SizedBox(height: 19),

            const AuthLabel('Password'),
            const SizedBox(height: 9),
            AuthField(
              controller: passwordController,
              hint: 'Create a password',
              icon: Icons.lock_outline_rounded,
              obscure: obscurePassword,
              suffix: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: muted,
                ),
              ),
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'Use at least 6 characters';
                }
                return null;
              },
            ),

            const SizedBox(height: 27),

            PrimaryButton(text: 'Create account', onPressed: createAccount),

            const SizedBox(height: 22),

            AuthDivider(),

            const SizedBox(height: 20),

            SocialButton(
              text: 'Sign up with Google',
              icon: Icons.g_mobiledata_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Google sign-up coming soon.')),
                );
              },
            ),

            const SizedBox(height: 27),

            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: muted),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    },
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        color: purple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// REUSABLE AUTH LAYOUT

class AuthLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 15, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
              ),

              const SizedBox(height: 15),

              const BrandLogo(),

              const SizedBox(height: 42),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.7,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                subtitle,
                style: const TextStyle(color: muted, fontSize: 14),
              ),

              const SizedBox(height: 35),

              child,
            ],
          ),
        ),
      ),
    );
  }
}

// REUSABLE TEXT FIELD

class AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final String? Function(String?)? validator;

  const AuthField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: muted),
        prefixIcon: Icon(icon, color: purple),
        suffixIcon: suffix,
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 19,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: purple),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}

// REUSABLE LABEL

class AuthLabel extends StatelessWidget {
  final String text;

  const AuthLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
    );
  }
}

// REUSABLE BUTTON

ButtonStyle primaryButtonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: purple,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: primaryButtonStyle(),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// DIVIDER

class AuthDivider extends StatelessWidget {
  const AuthDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: Colors.white12)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            'OR',
            style: TextStyle(color: muted, fontSize: 11, letterSpacing: 1),
          ),
        ),
        Expanded(child: Divider(color: Colors.white12)),
      ],
    );
  }
}

// SOCIAL BUTTON

class SocialButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 27),
        label: Text(text),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
