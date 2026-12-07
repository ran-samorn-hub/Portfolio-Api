import 'package:portfolio_api/src/icondata.dart';
import 'package:portfolio_api/src/project.dart';

class Profile {
  final String firstName;
  final String lastName;
  final String role;
  final String tagline;
  final String initials;
  final String bio;
  final String location;
  final String email;

  const Profile({
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.tagline,
    required this.initials,
    required this.bio,
    required this.location,
    required this.email,
  });

  String get fullName => '$firstName $lastName';
}

class PortfolioData {
  static const Profile profile = Profile(
    firstName: 'Ran',
    lastName: 'Samorn',
    role: 'Flutter Mobile App Leader',
    tagline:
        'Leading Flutter development and shipping reliable, user-friendly '
        'apps from idea to Play Store.',
    initials: 'RS',
    bio:
        'Flutter Mobile App Leader at Ecoinsoft Solution Co., Ltd. with 5+ '
        'years of experience in mobile development, technical leadership and '
        'project delivery. I have built and shipped apps for government and '
        'enterprise clients — from ministry project management and e-commerce '
        'to HRMS and super apps. BSc in Computer Science, Royal University of '
        'Phnom Penh.',
    location: 'Phnom Penh, Cambodia',
    email: 'mrrsamorn2018@gmail.com',
  );

  static const List<Stat> stats = [
    Stat(value: '5+', label: 'Years Exp.'),
    Stat(value: '7+', label: 'Apps Shipped'),
    Stat(value: '2', label: 'Platforms'),
  ];

  static const List<Project> projects = [
    Project(
      title: 'Ministry PM App (MOE & OCM)',
      category: 'Government',
      description: 'Project management app for the Ministry of Education and the Office of the Council of Ministers.',
      details:
          'A project-management platform for ministry-level workflows — '
          'planning, tracking and reporting on government projects. Developed '
          'and maintained with Flutter, integrated with backend services, and '
          'delivered through the full release cycle to production.',
      tech: ['Flutter', 'Dart', 'REST API', 'Provider'],
      icon: Icons.dashboard,
    ),
    Project(
      title: 'Phsar121',
      category: 'E-commerce',
      description: 'E-commerce and merchant app for the Phsar121 platform.',
      details:
          'E-commerce & merchant application covering storefront browsing, '
          'merchant tools and order flows. Built with Flutter and Dio-based '
          'service integration, with ongoing feature development and '
          'performance improvements.',
      tech: ['Flutter', 'Dio', 'REST API'],
      icon: Icons.storefront,
    ),
    Project(
      title: 'FT HR',
      category: 'Enterprise',
      description: 'HRMS app for FT — people and payroll workflows.',
      details:
          'Human-resource management system app: employee workflows, leave '
          'and administrative processes in a single mobile experience. '
          'Focused on clean UX, reliable data sync and maintainable code.',
      tech: ['Flutter', 'Dart', 'REST API'],
      icon: Icons.badge,
    ),
    Project(
      title: 'MAFF Super App',
      category: 'Government',
      description: 'Super app bundling Ministry of Agriculture services into one mobile experience.',
      details:
          'A ministry super app consolidating multiple services and '
          'workflows for the Ministry of Agriculture, Forestry and Fisheries '
          'into a single Flutter application with modular feature areas and '
          'centralized service integration.',
      tech: ['Flutter', 'Dart', 'REST API', 'GetX'],
      icon: Icons.apps,
    ),
    Project(
      title: 'MOE PA App',
      category: 'Government',
      description: 'Ministry of Education app, part of the MOE mobile suite.',
      details:
          'An app for the Ministry of Education (MOE PA) as part of the '
          'ministry mobile suite — developed with Flutter, integrated with '
          'backend services, and maintained across production releases.',
      tech: ['Flutter', 'Dart', 'REST API'],
      icon: Icons.school,
    ),
    Project(
      title: 'CamLife',
      category: 'Consumer',
      description: 'Consumer app with real-time chat and voice/video calling.',
      details:
          'A consumer mobile app featuring real-time socket chat and voice / '
          'video calling built on WebRTC and SIP. Worked on connection '
          'reliability, call UX and integration with the rest of the app.',
      tech: ['Flutter', 'WebRTC', 'SIP', 'Sockets'],
      icon: Icons.videoCall,
    ),
  ];

  static const List<String> categories = ['All', 'Government', 'E-commerce', 'Enterprise', 'Consumer'];

  static const List<Skill> skills = [
    Skill('Flutter / Dart', 0.95),
    Skill('GoogleMap (Marker · Polygon · Polyline · Meansure)', 0.95),
    Skill('Firebase( Messaging · Auth platform)', 0.90),
    Skill('API Integration (Dio · REST)', 0.9),
    Skill('State Management (Provider · Riverpod · GetX)', 0.85),
    Skill('Realtime (Sockets · WebRTC · SIP)', 0.75),
    Skill('Kotlin / Jetpack Compose', 0.7),
    Skill('Swift / SwiftUI', 0.7),
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Mobile Team Leader',
      company: 'Ecoinsoft Solution Co., Ltd.',
      period: '2026 — Present',
      description:
          'Leading the mobile team — reviewing tasks, guiding developers, '
          'planning solutions and keeping Flutter projects on schedule, '
          'including production Play Store releases.',
    ),
    Experience(
      role: 'Senior Mobile Developer',
      company: 'Ecoinsoft Solution Co., Ltd.',
      period: '2024 — 2026',
      description:
          'Developed and maintained Flutter applications across multiple '
          'client projects, solved technical problems, improved performance '
          'and mentored junior developers.',
    ),
    Experience(
      role: 'Mobile Developer',
      company: 'Ecoinsoft Solution Co., Ltd.',
      period: '2022 — 2024',
      description:
          'Implemented new features, fixed bugs and maintained production '
          'Flutter applications while collaborating with the team to meet '
          'deadlines.',
    ),
    Experience(
      role: 'Mobile Developer Intern',
      company: 'Ecoinsoft Solution Co., Ltd.',
      period: '2021 — 2022',
      description:
          'Started my career at Ecoinsoft — learning Flutter through real '
          'projects and assisting senior developers with development and bug '
          'fixing.',
    ),
  ];

  static const List<Education> education = [
    Education(school: 'Royal University of Phnom Penh', degree: 'Bachelor of Computer Science', period: '2019 — 2023'),
    Education(school: 'ETECH', degree: 'Complete short cours of Computer Science', period: '2020 — 2020'),
    Education(school: 'DON SOR HIGH SCHOOL', degree: 'Graduated grade 12', period: '2016-2019'),
    Education(school: 'MENCHEY SECONDARY SCHOOL', degree: 'Graduated grade 9', period: '2013 — 2019'),
    Education(school: 'TOUL BROR SREY PRIMARY SCHOOL', degree: 'Graduated grade 6', period: '2007 — 2013'),
  ];

  static const List<ContactItem> contacts = [
    ContactItem(
      label: 'Email',
      value: 'mrrsamorn2018@gmail.com',
      url: 'mailto:mrrsamorn2018@gmail.com',
      icon: Icons.email,
    ),
    ContactItem(label: 'Phone', value: '+855 86 206 707', url: 'tel:+85586206707', icon: Icons.call),
    ContactItem(label: 'Telegram', value: 'ran_samorn', url: 'tel:ran_samorn', icon: Icons.call),
    ContactItem(
      label: 'Location',
      value: 'Phnom Penh, Cambodia',
      url: 'https://maps.google.com/?q=Phnom+Penh,Cambodia',
      icon: Icons.locationOn,
    ),
  ];
}

class Stat {
  final String value;
  final String label;
  const Stat({required this.value, required this.label});
}
