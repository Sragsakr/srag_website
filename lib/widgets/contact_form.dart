import 'package:flutter/material.dart';
import '../services/validators.dart';
import '../services/form_service.dart';
import '../services/rate_limit_service.dart';
import 'form_messages.dart';

class ContactForm extends StatefulWidget {
  final VoidCallback? onSubmissionSuccess;

  const ContactForm({
    super.key,
    this.onSubmissionSuccess,
  });

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _messageController;
  late final TextEditingController _phoneController;

  bool _isSubmitting = false;
  FormSubmissionResult? _submissionResult;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _messageController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Check rate limit
    final rateLimitResult = await RateLimitService.checkRateLimit();
    if (!rateLimitResult.allowed) {
      if (mounted) {
        setState(() {
          _submissionResult = FormSubmissionResult.error(
            message: rateLimitResult.message ?? 'Too many submissions. Please try again later.',
          );
        });
      }
      return;
    }

    setState(() {
      _isSubmitting = true;
      _submissionResult = null;
    });

    try {
      final result = await FormService.submitContactForm(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        message: _messageController.text.trim(),
        phone: _phoneController.text.trim(),
      );

      if (mounted) {
        setState(() {
          _submissionResult = result;
          _isSubmitting = false;

          if (result.success) {
            // Record submission for rate limiting
            RateLimitService.recordSubmission();
            // Clear form on success
            _nameController.clear();
            _emailController.clear();
            _messageController.clear();
            _phoneController.clear();
            // Notify parent widget
            widget.onSubmissionSuccess?.call();
            // Auto-dismiss success message after 5 seconds
            Future.delayed(const Duration(seconds: 5), () {
              if (mounted) {
                setState(() {
                  _submissionResult = null;
                });
              }
            });
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _submissionResult = FormSubmissionResult.error(
            message: 'An unexpected error occurred. Please try again.',
          );
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_submissionResult != null) ...[
              if (_submissionResult!.success)
                FormSuccessMessage(
                  message: _submissionResult!.message,
                  onDismiss: () {
                    setState(() {
                      _submissionResult = null;
                    });
                  },
                )
              else
                FormErrorMessage(
                  message: _submissionResult!.message,
                  onDismiss: () {
                    setState(() {
                      _submissionResult = null;
                    });
                  },
                ),
              const SizedBox(height: 24),
            ],
            if (_isSubmitting)
              const FormLoadingMessage()
            else ...[
              // Name field
              TextFormField(
                controller: _nameController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: 'Name',
                  hintText: 'Your full name',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: Validators.validateName,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),

              // Email field
              TextFormField(
                controller: _emailController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'your.email@example.com',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: Validators.validateEmail,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // Phone field (optional)
              TextFormField(
                controller: _phoneController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: 'Phone (optional)',
                  hintText: '+1 (555) 000-0000',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: Validators.validatePhone,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              // Message field
              TextFormField(
                controller: _messageController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: 'Message',
                  hintText: 'Tell me about your project or inquiry...',
                  prefixIcon: const Icon(Icons.message_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: Validators.validateMessage,
                maxLines: 6,
                minLines: 4,
                textInputAction: TextInputAction.newline,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 24),

              // Submit button
              ElevatedButton.icon(
                onPressed: _isSubmitting ? null : _handleSubmit,
                icon: const Icon(Icons.send),
                label: const Text('Send Message'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  disabledBackgroundColor: theme.colorScheme.primary.withValues(alpha: 0.5),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
