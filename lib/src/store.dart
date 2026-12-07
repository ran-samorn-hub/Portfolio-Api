import 'package:portfolio_api/src/project.dart';

import 'models.dart';

class PortfolioStore {
  Profile profile;
  final Map<String, Stat> stats;
  final Map<String, Project> projects;
  final Map<String, Skill> skills;
  final Map<String, Experience> experiences;
  final Map<String, Education> education;
  final Map<String, ContactItem> contacts;

  PortfolioStore({Profile? profile})
    : profile = profile ?? PortfolioData.profile,
      stats = _seed(PortfolioData.stats),
      projects = _seed(PortfolioData.projects),
      skills = _seed(PortfolioData.skills),
      experiences = _seed(PortfolioData.experiences),
      education = _seed(PortfolioData.education),
      contacts = _seed(PortfolioData.contacts);

  static Map<String, T> _seed<T>(List<T> items) {
    final map = <String, T>{};
    for (var i = 0; i < items.length; i++) {
      map['${i + 1}'] = items[i];
    }
    return map;
  }
}
