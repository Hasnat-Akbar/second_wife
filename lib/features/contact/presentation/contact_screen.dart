import 'package:flutter/material.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Padding(
      padding: const EdgeInsets.only(top: 120, bottom: 80, left: 24, right: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Get in Touch',
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge
                      ?.copyWith(color: AppColors.primary)),
              const SizedBox(height: 16),
              Text('We\'d love to hear from you. Drop us a line.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: AppColors.onSurfaceVariant)),
              const SizedBox(height: 60),
              Flex(
                direction: isDesktop ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form Column
                  Expanded(
                    flex: isDesktop ? 5 : 0,
                    child: GlassContainer(
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Send a Message',
                              style: Theme.of(context).textTheme.headlineLarge),
                          const SizedBox(height: 32),
                          TextFormField(
                              decoration: const InputDecoration(
                                  labelText: 'Your Name',
                                  prefixIcon: Icon(Icons.person))),
                          const SizedBox(height: 24),
                          TextFormField(
                              decoration: const InputDecoration(
                                  labelText: 'Email Address',
                                  prefixIcon: Icon(Icons.email))),
                          const SizedBox(height: 24),
                          TextFormField(
                            decoration: const InputDecoration(
                                labelText: 'How can we help?',
                                alignLabelWithHint: true),
                            maxLines: 5,
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.send),
                              label: const Text('Send Message'),
                              style: ElevatedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 20)),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content:
                                          Text('Message sent successfully!'),
                                      backgroundColor:
                                          AppColors.primaryContainer),
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  if (isDesktop)
                    const SizedBox(width: 40)
                  else
                    const SizedBox(height: 40),

                  // Info Column
                  Expanded(
                    flex: isDesktop ? 4 : 0,
                    child: Column(
                      children: [
                        _ContactInfoCard(
                            icon: Icons.location_on,
                            title: 'Location',
                            subtitle: '123 Charcoal Avenue, City'),
                        const SizedBox(height: 24),
                        _ContactInfoCard(
                            icon: Icons.call,
                            title: 'Phone',
                            subtitle: '(555) 123-4567'),
                        const SizedBox(height: 24),
                        _ContactInfoCard(
                            icon: Icons.mail,
                            title: 'Email',
                            subtitle: 'reservations@secondwife.com'),
                        const SizedBox(height: 24),
                        _ContactInfoCard(
                            icon: Icons.schedule,
                            title: 'Hours',
                            subtitle:
                                'Mon-Sun: 12:00 PM - 1:00 AM\nKitchen closes at 12:30 AM'),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ContactInfoCard(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(subtitle,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.onSurfaceVariant, height: 1.5)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
