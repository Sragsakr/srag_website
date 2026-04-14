import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/contact_form.dart';
import '../models/profile.dart';
import '../services/data_loader.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  late Future<Profile> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = DataLoader().loadProfile();
  }

  Future<void> _launchEmail(String email) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'Portfolio Inquiry',
      },
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchLinkedIn(String linkedinUrl) async {
    final uri = Uri.parse(linkedinUrl);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return FutureBuilder<Profile>(
      future: _profileFuture,
      builder: (context, snapshot) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Get In Touch',
                      style: theme.textTheme.displayMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Have a project in mind? I\'d love to hear from you.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Main content
              if (isMobile)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Contact form
                      const ContactForm(),
                      const SizedBox(height: 32),
                      // Fallback contact methods
                      if (snapshot.hasData) _buildFallbackMethods(theme, snapshot.data!),
                    ],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Contact form
                      const Expanded(
                        flex: 2,
                        child: ContactForm(),
                      ),
                      const SizedBox(width: 48),
                      // Fallback contact methods
                      if (snapshot.hasData)
                        Expanded(
                          flex: 1,
                          child: _buildFallbackMethods(theme, snapshot.data!),
                        ),
                    ],
                  ),
                ),

              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFallbackMethods(ThemeData theme, Profile profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Other Ways to Connect',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _contactMethodCard(
          theme: theme,
          icon: Icons.email_outlined,
          label: 'Email',
          value: profile.email,
          onTap: () => _launchEmail(profile.email),
        ),
        const SizedBox(height: 12),
        _contactMethodCard(
          theme: theme,
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: profile.phone,
          onTap: () => _launchPhone(profile.phone),
        ),
        const SizedBox(height: 12),
        if (profile.links.linkedin != null)
          _contactMethodCard(
            theme: theme,
            icon: Icons.language,
            label: 'LinkedIn',
            value: profile.links.linkedin ?? '',
            onTap: () => _launchLinkedIn(profile.links.linkedin ?? ''),
          ),
      ],
    );
  }

  Widget _contactMethodCard({
    required ThemeData theme,
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: theme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.outline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward,
              size: 16,
              color: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}
