import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:taskati/features/auth/logic/auth_cubit.dart';
import 'package:taskati/features/auth/logic/auth_state.dart';
import 'package:taskati/core/providers/theme_provider.dart';
import 'package:taskati/core/widgets/widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _emailSent = false;
  int _resendCooldown = 0;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleForgotPassword() {
    print('🔍 ForgotPassword: Starting validation');
    if (_formKey.currentState?.validate() ?? false) {
      print('✅ ForgotPassword: Validation passed, sending request');
      print('📧 Email: ${_emailController.text.trim()}');
      context.read<AuthCubit>().forgotPassword(
        email: _emailController.text.trim(),
      );
    } else {
      print('❌ ForgotPassword: Validation failed');
    }
  }

  void _handleResendEmail() {
    if (_resendCooldown > 0) return;

    context.read<AuthCubit>().resendVerification(
      email: _emailController.text.trim(),
    );
    _startResendCooldown();
  }

  void _startResendCooldown() {
    setState(() {
      _resendCooldown = 30; // 30 seconds cooldown
    });

    final timer = Stream.periodic(const Duration(seconds: 1), (i) => 30 - i - 1)
        .take(30)
        .listen((secondsLeft) {
          if (mounted) {
            setState(() {
              _resendCooldown = secondsLeft;
            });
          }
        });

    timer.onDone(() {
      if (mounted) {
        setState(() {
          _resendCooldown = 0;
        });
      }
    });
  }

  void _navigateBack() {
    Navigator.of(context).pop();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthForgotPasswordError) {
              _showErrorSnackBar(state.message);
            } else if (state is AuthForgotPasswordSuccess) {
              _showSuccessSnackBar(state.message);
              setState(() {
                _emailSent = true;
              });
            } else if (state is AuthResendVerificationError) {
              _showErrorSnackBar(state.message);
            } else if (state is AuthResendVerificationSuccess) {
              _showSuccessSnackBar(state.message);
            }
          },
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                onPressed: _navigateBack,
              ),
              title: Text(
                'Forgot Password',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Header Section
                    _buildHeader(),
                    const SizedBox(height: 40),

                    // Email Form or Success Message
                    if (!_emailSent) ...[
                      _buildEmailForm(),
                      const SizedBox(height: 32),
                      _buildSendButton(),
                    ] else ...[
                      _buildSuccessMessage(),
                      const SizedBox(height: 32),
                      _buildResendSection(),
                    ],

                    const SizedBox(height: 40),

                    // Back to Sign In
                    _buildBackToSignInLink(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.lock_reset_outlined,
          size: 64,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(height: 24),
        Text(
          _emailSent ? 'Check Your Email' : 'Forgot Password?',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _emailSent
              ? 'We have sent password reset instructions to your email address.'
              : 'No worries! Enter your email address and we will send you a reset link.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailForm() {
    return Form(
      key: _formKey,
      child: CustomTextField(
        label: 'Email Address',
        hintText: 'Enter your email address',
        controller: _emailController,
        keyboardType: TextInputType.emailAddress,
        prefixIcon: Icons.email_outlined,
        validator: _validateEmail,
      ),
    );
  }

  Widget _buildSendButton() {
    return BlocBuilder<AuthCubit, AuthState>(
      buildWhen: (previous, current) {
        return current is AuthForgotPasswordLoading ||
            current is AuthForgotPasswordSuccess ||
            current is AuthForgotPasswordError ||
            current is AuthInitial;
      },
      builder: (context, state) {
        final isLoading = state is AuthForgotPasswordLoading;

        return CustomButton(
          text: 'Send Reset Link',
          onPressed: isLoading ? null : _handleForgotPassword,
          width: double.infinity,
          height: 56,
          fontSize: 18,
          isLoading: isLoading,
          icon: Icons.email_outlined,
        );
      },
    );
  }

  Widget _buildSuccessMessage() {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade200, width: 1),
      ),
      child: Column(
        children: [
          Icon(
            Icons.mark_email_read_outlined,
            size: 48,
            color: Colors.green.shade600,
          ),
          const SizedBox(height: 16),
          Text(
            'Email Sent Successfully!',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please check your email and follow the instructions to reset your password.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.green.shade700,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResendSection() {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          "Didn't receive the email?",
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 16),
        BlocBuilder<AuthCubit, AuthState>(
          buildWhen: (previous, current) {
            return current is AuthResendVerificationLoading ||
                current is AuthResendVerificationSuccess ||
                current is AuthResendVerificationError ||
                current is AuthInitial;
          },
          builder: (context, state) {
            final isResending = state is AuthResendVerificationLoading;

            return CustomButton(
              text: _resendCooldown > 0
                  ? 'Resend in ${_resendCooldown}s'
                  : 'Resend Email',
              onPressed: (isResending || _resendCooldown > 0)
                  ? null
                  : _handleResendEmail,
              width: double.infinity,
              height: 48,
              fontSize: 16,
              isLoading: isResending,
              backgroundColor: theme.colorScheme.secondary,
            );
          },
        ),
      ],
    );
  }

  Widget _buildBackToSignInLink() {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.arrow_back, size: 16, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        TextButton(
          onPressed: _navigateBack,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Back to Sign In',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
