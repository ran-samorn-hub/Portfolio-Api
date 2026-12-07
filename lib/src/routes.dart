import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'icondata.dart';
import 'models.dart';
import 'project.dart';
import 'store.dart';

Router buildRouter(PortfolioStore store) {
  final router = Router(notFoundHandler: (Request request) {
    return _json({'error': 'Not found'}, status: 404);
  })
    ..get('/', (Request request) => _json({
          'name': 'Portfolio API',
          'endpoints': [
            'GET /api',
            'GET /api/health',
            'GET /api/profile',
            'PUT /api/profile',
            'GET|POST /api/stats',
            'GET|PUT|DELETE /api/stats/:id',
            'GET|POST /api/projects',
            'GET|PUT|DELETE /api/projects/:id',
            'GET|POST /api/skills',
            'GET|PUT|DELETE /api/skills/:id',
            'GET|POST /api/experiences',
            'GET|PUT|DELETE /api/experiences/:id',
            'GET|POST /api/education',
            'GET|PUT|DELETE /api/education/:id',
            'GET|POST /api/contacts',
            'GET|PUT|DELETE /api/contacts/:id',
          ],
        }))
    ..get('/api/health', (Request request) => _json({
          'status': 'ok',
          'time': DateTime.now().toIso8601String(),
        }))
    ..get('/api', (Request request) => _json(portfolioToJson(store)))
    ..get('/api/profile', (Request request) => _json(_profileToJson(store.profile)))
    ..put('/api/profile', (Request request) async {
      final body = await _readJsonBody(request);
      if (body == null) return _json({'error': 'Invalid JSON body'}, status: 400);
      final profile = _parse(body, _profileFromJson);
      if (profile == null) {
        return _json({'error': 'Invalid profile payload'}, status: 400);
      }
      store.profile = profile;
      return _json(_profileToJson(store.profile));
    });

  _collection(router, '/api/stats', store.stats, _statFromJson, _statToJson);
  _collection(router, '/api/projects', store.projects, _projectFromJson, _projectToJson);
  _collection(router, '/api/skills', store.skills, _skillFromJson, _skillToJson);
  _collection(router, '/api/experiences', store.experiences, _experienceFromJson, _experienceToJson);
  _collection(router, '/api/education', store.education, _educationFromJson, _educationToJson);
  _collection(router, '/api/contacts', store.contacts, _contactFromJson, _contactToJson);

  return router;
}

Map<String, dynamic> portfolioToJson(PortfolioStore store) => {
      'profile': _profileToJson(store.profile),
      'stats': _withIds(store.stats, _statToJson),
      'projects': _withIds(store.projects, _projectToJson),
      'skills': _withIds(store.skills, _skillToJson),
      'experiences': _withIds(store.experiences, _experienceToJson),
      'education': _withIds(store.education, _educationToJson),
      'contacts': _withIds(store.contacts, _contactToJson),
    };

Map<String, dynamic> _profileToJson(Profile p) => {
      'firstName': p.firstName,
      'lastName': p.lastName,
      'role': p.role,
      'tagline': p.tagline,
      'initials': p.initials,
      'bio': p.bio,
      'location': p.location,
      'email': p.email,
    };

Profile _profileFromJson(Map<String, dynamic> json) => Profile(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      role: json['role'] as String,
      tagline: json['tagline'] as String,
      initials: json['initials'] as String,
      bio: json['bio'] as String,
      location: json['location'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _statToJson(Stat s) => {'value': s.value, 'label': s.label};

Stat _statFromJson(Map<String, dynamic> json) => Stat(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _projectToJson(Project p) => {
      'title': p.title,
      'category': p.category,
      'description': p.description,
      'details': p.details,
      'tech': p.tech,
      'icon': p.icon.codePoint.toRadixString(16),
      if (p.link != null) 'link': p.link,
    };

Project _projectFromJson(Map<String, dynamic> json) => Project(
      title: json['title'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      details: json['details'] as String,
      tech: (json['tech'] as List?)?.cast<String>() ?? const [],
      icon: iconFromJson(json['icon']),
      link: json['link'] as String?,
    );

Map<String, dynamic> _skillToJson(Skill s) => {'name': s.name, 'level': s.level};

Skill _skillFromJson(Map<String, dynamic> json) => Skill(
      json['name'] as String,
      (json['level'] as num).toDouble(),
    );

Map<String, dynamic> _experienceToJson(Experience e) => {
      'role': e.role,
      'company': e.company,
      'period': e.period,
      'description': e.description,
    };

Experience _experienceFromJson(Map<String, dynamic> json) => Experience(
      role: json['role'] as String,
      company: json['company'] as String,
      period: json['period'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _educationToJson(Education e) =>
    {'school': e.school, 'degree': e.degree, 'period': e.period};

Education _educationFromJson(Map<String, dynamic> json) => Education(
      school: json['school'] as String,
      degree: json['degree'] as String,
      period: json['period'] as String,
    );

Map<String, dynamic> _contactToJson(ContactItem c) => {
      'label': c.label,
      'value': c.value,
      'url': c.url,
      'icon': c.icon.codePoint.toRadixString(16),
    };

ContactItem _contactFromJson(Map<String, dynamic> json) => ContactItem(
      label: json['label'] as String,
      value: json['value'] as String,
      url: json['url'] as String,
      icon: iconFromJson(json['icon']),
    );

void _collection<T>(
  Router router,
  String path,
  Map<String, T> items,
  T Function(Map<String, dynamic>) fromJson,
  Map<String, dynamic> Function(T) toJson,
) {
  router.get(path, (Request request) {
    return _json(_withIds(items, toJson));
  });

  router.post(path, (Request request) async {
    final body = await _readJsonBody(request);
    if (body == null) return _json({'error': 'Invalid JSON body'}, status: 400);
    final id = body['id'] as String? ?? _nextId(items);
    if (items.containsKey(id)) {
      return _json({'error': 'Resource with id $id already exists'}, status: 409);
    }
    body.remove('id');
    final item = _parse(body, fromJson);
    if (item == null) return _json({'error': 'Invalid request body'}, status: 400);
    items[id] = item;
    return _json({...toJson(item), 'id': id}, status: 201);
  });

  router.get('$path/<id>', (Request request) {
    final id = request.params['id']!;
    final item = items[id];
    if (item == null) return _json({'error': 'Not found'}, status: 404);
    return _json({...toJson(item), 'id': id});
  });

  router.put('$path/<id>', (Request request) async {
    final id = request.params['id']!;
    if (!items.containsKey(id)) {
      return _json({'error': 'Not found'}, status: 404);
    }
    final body = await _readJsonBody(request);
    if (body == null) return _json({'error': 'Invalid JSON body'}, status: 400);
    body.remove('id');
    final item = _parse(body, fromJson);
    if (item == null) return _json({'error': 'Invalid request body'}, status: 400);
    items[id] = item;
    return _json({...toJson(item), 'id': id});
  });

  router.delete('$path/<id>', (Request request) {
    final id = request.params['id']!;
    if (items.remove(id) == null) {
      return _json({'error': 'Not found'}, status: 404);
    }
    return Response(204);
  });
}

List<Map<String, dynamic>> _withIds<T>(
  Map<String, T> items,
  Map<String, dynamic> Function(T) toJson,
) {
  return items.entries.map((e) => {...toJson(e.value), 'id': e.key}).toList();
}

Response _json(Object? body, {int status = 200}) {
  return Response(
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
    body: jsonEncode(body),
  );
}

Future<Map<String, dynamic>?> _readJsonBody(Request request) async {
  final raw = await utf8.decodeStream(request.read());
  if (raw.trim().isEmpty) return null;
  try {
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}

T? _parse<T>(Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJson) {
  try {
    return fromJson(json);
  } on Object {
    return null;
  }
}

String _nextId(Map<String, Object?> items) {
  var max = 0;
  for (final key in items.keys) {
    final value = int.tryParse(key);
    if (value != null && value > max) max = value;
  }
  return '${max + 1}';
}
