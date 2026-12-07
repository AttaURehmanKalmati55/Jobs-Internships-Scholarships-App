enum OpportunityCategory { job, internship, scholarship }

class Opportunity {
  final String id;
  final String title;
  final String organization;
  final String location;
  final String workMode;
  final String postedAgo;
  final String badgeText;
  final OpportunityCategory category;
  final String description;
  final List<String> requirements;
  final String deadline;
  bool isSaved;

  Opportunity({
    required this.id,
    required this.title,
    required this.organization,
    required this.location,
    required this.workMode,
    required this.postedAgo,
    required this.badgeText,
    required this.category,
    required this.description,
    required this.requirements,
    required this.deadline,
    this.isSaved = false,
  });
}

class ApplicationRecord {
  final String id;
  final String title;
  final String organization;
  final String status;
  final String dateText;

  ApplicationRecord({
    required this.id,
    required this.title,
    required this.organization,
    required this.status,
    required this.dateText,
  });
}

class PortalStore {
  static final List<Opportunity> opportunities = [];
  static final List<ApplicationRecord> applications = [];

  static void addOpportunity({
    required String title,
    required String organization,
    required String location,
    required String workMode,
    required String badgeText,
    required OpportunityCategory category,
    required String description,
    required List<String> requirements,
    required String deadline,
    bool isSaved = false,
  }) {
    opportunities.insert(
      0,
      Opportunity(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title.trim(),
        organization: organization.trim(),
        location: location.trim(),
        workMode: workMode.trim(),
        postedAgo: 'Just now',
        badgeText: badgeText.trim(),
        category: category,
        description: description.trim(),
        requirements: requirements
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList(),
        deadline: deadline.trim(),
        isSaved: isSaved,
      ),
    );
  }

  static void applyToOpportunity(Opportunity opportunity) {
    final alreadyApplied = applications.any(
      (a) =>
          a.title.toLowerCase() == opportunity.title.toLowerCase() &&
          a.organization.toLowerCase() == opportunity.organization.toLowerCase(),
    );
    if (alreadyApplied) return;

    applications.insert(
      0,
      ApplicationRecord(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: opportunity.title,
        organization: opportunity.organization,
        status: 'Applied',
        dateText: 'Applied on ${DateTime.now().toIso8601String().split("T").first}',
      ),
    );
  }
}

