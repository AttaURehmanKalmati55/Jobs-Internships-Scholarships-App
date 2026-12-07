import 'package:flutter/material.dart';
import '../models/opportunity.dart';
import '../theme/app_theme.dart';

class ApplicationsScreen extends StatelessWidget {
  final List<ApplicationRecord> applications;

  const ApplicationsScreen({super.key, required this.applications});

  Color _cardColor(String status) {
    switch (status) {
      case 'Under Review':
        return const Color(0xFFF6D365);
      case 'Accepted':
        return const Color(0xFF9AE6B4);
      default:
        return const Color(0xFF63B3ED);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'My Applications',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkNavy,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: applications.isEmpty
                  ? const Center(
                      child: Text(
                        'No applications submitted yet.',
                        style: TextStyle(color: AppTheme.textMuted),
                      ),
                    )
                  : ListView.separated(
                      itemCount: applications.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final app = applications[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _cardColor(app.status),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${app.status} - ${app.title} - ${app.organization}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.darkNavy,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                app.dateText,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.darkNavy,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            Text(
              'Total Applications: ${applications.length}',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkNavy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

