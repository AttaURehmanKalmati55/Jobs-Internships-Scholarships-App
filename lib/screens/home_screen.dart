import 'package:flutter/material.dart';
import '../models/opportunity.dart';
import '../theme/app_theme.dart';
import 'jobs_list_screen.dart';
import 'job_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onGoToProfile;
  final Function(Opportunity) onApply;

  const HomeScreen({
    super.key,
    required this.onGoToProfile,
    required this.onApply,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openFilteredList(OpportunityCategory? category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => JobsListScreen(
          initialCategory: category,
          onApply: (op) {
            widget.onApply(op);
            setState(() {});
          },
        ),
      ),
    ).then((_) => setState(() {}));
  }

  void _openAddOpportunityDialog() {
    final titleController = TextEditingController();
    final orgController = TextEditingController();
    final locationController = TextEditingController();
    final modeController = TextEditingController();
    final badgeController = TextEditingController();
    final descController = TextEditingController();
    final reqController = TextEditingController();
    final deadlineController = TextEditingController();
    OpportunityCategory selectedCategory = OpportunityCategory.job;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Opportunity'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<OpportunityCategory>(
                      value: selectedCategory,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: const [
                        DropdownMenuItem(
                          value: OpportunityCategory.job,
                          child: Text('IT Job'),
                        ),
                        DropdownMenuItem(
                          value: OpportunityCategory.internship,
                          child: Text('Internship'),
                        ),
                        DropdownMenuItem(
                          value: OpportunityCategory.scholarship,
                          child: Text('Scholarship'),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() => selectedCategory = val);
                        }
                      },
                    ),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Title'),
                    ),
                    TextField(
                      controller: orgController,
                      decoration: const InputDecoration(labelText: 'Organization / Provider'),
                    ),
                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(labelText: 'Location'),
                    ),
                    TextField(
                      controller: modeController,
                      decoration: const InputDecoration(labelText: 'Work Mode / Type'),
                    ),
                    TextField(
                      controller: badgeController,
                      decoration: const InputDecoration(labelText: 'Badge / Status'),
                    ),
                    TextField(
                      controller: descController,
                      decoration: const InputDecoration(labelText: 'Description'),
                    ),
                    TextField(
                      controller: reqController,
                      decoration: const InputDecoration(labelText: 'Requirements (comma separated)'),
                    ),
                    TextField(
                      controller: deadlineController,
                      decoration: const InputDecoration(labelText: 'Deadline'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        orgController.text.trim().isEmpty) {
                      return;
                    }
                    PortalStore.addOpportunity(
                      title: titleController.text,
                      organization: orgController.text,
                      location: locationController.text.isEmpty
                          ? 'Remote'
                          : locationController.text,
                      workMode: modeController.text.isEmpty
                          ? 'Full-Time'
                          : modeController.text,
                      badgeText: badgeController.text.isEmpty
                          ? 'Open'
                          : badgeController.text,
                      category: selectedCategory,
                      description: descController.text,
                      requirements: reqController.text.split(','),
                      deadline: deadlineController.text.isEmpty
                          ? 'Open'
                          : deadlineController.text,
                    );
                    setState(() {});
                    Navigator.pop(ctx);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final recommended = PortalStore.opportunities.take(3).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 40),
                Row(
                  children: [
                    GestureDetector(
                      onTap: widget.onGoToProfile,
                      child: const CircleAvatar(
                        radius: 16,
                        backgroundColor: AppTheme.primaryBlue,
                        child: Icon(Icons.person, color: Colors.white, size: 18),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.darkNavy,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: AppTheme.primaryBlue),
                  onPressed: _openAddOpportunityDialog,
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Hello',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkNavy,
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Latest Opportunities',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E7E6C),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _CategoryChip(
                    label: 'Jobs',
                    bgColor: const Color(0xFF7CC6FE),
                    textColor: AppTheme.darkNavy,
                    onTap: () => _openFilteredList(OpportunityCategory.job),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CategoryChip(
                    label: 'Internships',
                    bgColor: AppTheme.accentGreen,
                    textColor: Colors.white,
                    onTap: () => _openFilteredList(OpportunityCategory.internship),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CategoryChip(
                    label: 'Scholarships',
                    bgColor: AppTheme.primaryBlue,
                    textColor: Colors.white,
                    onTap: () => _openFilteredList(OpportunityCategory.scholarship),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recommended for You',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.darkNavy,
                  ),
                ),
                TextButton(
                  onPressed: () => _openFilteredList(null),
                  child: const Text('See All'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (recommended.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'No opportunities added yet. Tap + to add an IT Job, Internship, or Scholarship.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.textMuted),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recommended.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) {
                  final item = recommended[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => JobDetailsScreen(
                            opportunity: item,
                            onApply: (op) {
                              widget.onApply(op);
                              setState(() {});
                            },
                          ),
                        ),
                      ).then((_) => setState(() {}));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.work_outline, color: AppTheme.primaryBlue, size: 22),
                          Text(
                            item.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.darkNavy,
                            ),
                          ),
                          Text(
                            item.badgeText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.bgColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
