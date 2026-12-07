import 'icondata.dart';

class Project {
  final String title;
  final String category;
  final String description;
  final String details;
  final List<String> tech;
  final IconData icon;
  final String? link;

  const Project({
    required this.title,
    required this.category,
    required this.description,
    required this.details,
    required this.tech,
    required this.icon,
    this.link,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'category': category,
        'description': description,
        'details': details,
        'tech': tech,
        'icon': icon.codePoint.toRadixString(16),
        if (link != null) 'link': link,
      };

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        title: json['title'] as String,
        category: json['category'] as String,
        description: json['description'] as String,
        details: json['details'] as String,
        tech: (json['tech'] as List?)?.cast<String>() ?? const [],
        icon: iconFromJson(json['icon']),
        link: json['link'] as String?,
      );
}

class Skill {
  final String name;
  final double level;

  const Skill(this.name, this.level);

  Map<String, dynamic> toJson() => {'name': name, 'level': level};

  factory Skill.fromJson(Map<String, dynamic> json) => Skill(
        json['name'] as String,
        (json['level'] as num).toDouble(),
      );
}

class Experience {
  final String role;
  final String company;
  final String period;
  final String description;

  const Experience({
    required this.role,
    required this.company,
    required this.period,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
        'role': role,
        'company': company,
        'period': period,
        'description': description,
      };

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
        role: json['role'] as String,
        company: json['company'] as String,
        period: json['period'] as String,
        description: json['description'] as String,
      );
}

class Education {
  final String school;
  final String degree;
  final String period;

  const Education({
    required this.school,
    required this.degree,
    required this.period,
  });

  Map<String, dynamic> toJson() =>
      {'school': school, 'degree': degree, 'period': period};

  factory Education.fromJson(Map<String, dynamic> json) => Education(
        school: json['school'] as String,
        degree: json['degree'] as String,
        period: json['period'] as String,
      );
}

class ContactItem {
  final String label;
  final String value;
  final String url;
  final IconData icon;

  const ContactItem({
    required this.label,
    required this.value,
    required this.url,
    required this.icon,
  });

  Map<String, dynamic> toJson() => {
        'label': label,
        'value': value,
        'url': url,
        'icon': icon.codePoint.toRadixString(16),
      };

  factory ContactItem.fromJson(Map<String, dynamic> json) => ContactItem(
        label: json['label'] as String,
        value: json['value'] as String,
        url: json['url'] as String,
        icon: iconFromJson(json['icon']),
      );
}
