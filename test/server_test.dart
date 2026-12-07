import 'dart:convert';

import 'package:portfolio_api/portfolio_api.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

void main() {
  late Handler handler;

  setUp(() {
    handler = createHandler();
  });

  Future<Response> request(String method, String path, {Object? body}) async {
    return handler(Request(
      method,
      Uri.parse('http://localhost$path'),
      body: body == null ? null : jsonEncode(body),
      headers: body == null ? null : {'content-type': 'application/json'},
    ));
  }

  Future<String> bodyOf(Response response) => utf8.decodeStream(response.read());

  Future<Map<String, dynamic>> jsonOf(Response response) async =>
      jsonDecode(await bodyOf(response)) as Map<String, dynamic>;

  test('GET /api/health returns ok', () async {
    final response = await request('GET', '/api/health');
    expect(response.statusCode, 200);
    final data = await jsonOf(response);
    expect(data['status'], 'ok');
  });

  test('GET / returns endpoint index', () async {
    final response = await request('GET', '/');
    expect(response.statusCode, 200);
    final data = await jsonOf(response);
    expect(data['name'], 'Portfolio API');
  });

  group('profile', () {
    test('GET /api/profile returns seeded profile', () async {
      final response = await request('GET', '/api/profile');
      expect(response.statusCode, 200);
      final data = await jsonOf(response);
      expect(data['firstName'], 'Ran');
      expect(data['lastName'], 'Samorn');
    });

    test('PUT /api/profile updates the profile', () async {
      final updated = await request('PUT', '/api/profile', body: {
        'firstName': 'Ran',
        'lastName': 'Samorn',
        'role': 'CTO',
        'tagline': 'tagline',
        'initials': 'RS',
        'bio': 'bio',
        'location': 'Phnom Penh, Cambodia',
        'email': 'mrrsamorn2018@gmail.com',
      });
      expect(updated.statusCode, 200);
      expect((await jsonOf(updated))['role'], 'CTO');

      final got = await request('GET', '/api/profile');
      expect((await jsonOf(got))['role'], 'CTO');
    });

    test('PUT /api/profile rejects incomplete payload', () async {
      final response = await request('PUT', '/api/profile', body: {'role': 'CTO'});
      expect(response.statusCode, 400);
    });
  });

  group('projects', () {
    test('GET /api/projects lists seeded projects', () async {
      final response = await request('GET', '/api/projects');
      expect(response.statusCode, 200);
      final list = jsonDecode(await bodyOf(response)) as List<dynamic>;
      expect(list, hasLength(6));
      expect((list.first as Map<String, dynamic>)['id'], '1');
    });

    test('GET /api/projects/:id returns one project', () async {
      final response = await request('GET', '/api/projects/2');
      expect(response.statusCode, 200);
      expect((await jsonOf(response))['title'], 'Phsar121');
    });

    test('GET /api/projects/:id returns 404 when missing', () async {
      final response = await request('GET', '/api/projects/99');
      expect(response.statusCode, 404);
    });

    test('create, update and delete a project', () async {
      final created = await request('POST', '/api/projects', body: {
        'title': 'New App',
        'category': 'Consumer',
        'description': 'A new app',
        'details': 'Details here',
        'tech': ['Flutter'],
        'icon': 'apps',
      });
      expect(created.statusCode, 201);
      final createdData = await jsonOf(created);
      expect(createdData['id'], '7');

      final updated = await request('PUT', '/api/projects/7', body: {
        'title': 'Renamed App',
        'category': 'Consumer',
        'description': 'A new app',
        'details': 'Details here',
        'tech': ['Flutter'],
        'icon': 'apps',
      });
      expect(updated.statusCode, 200);
      expect((await jsonOf(updated))['title'], 'Renamed App');

      final deleted = await request('DELETE', '/api/projects/7');
      expect(deleted.statusCode, 204);

      final missing = await request('GET', '/api/projects/7');
      expect(missing.statusCode, 404);
    });

    test('POST with duplicate id returns 409', () async {
      final response = await request('POST', '/api/projects', body: {
        'id': '1',
        'title': 'Dup',
        'category': 'Consumer',
        'description': 'dup',
        'details': 'dup',
        'tech': [],
        'icon': 'apps',
      });
      expect(response.statusCode, 409);
    });

    test('POST with malformed JSON returns 400', () async {
      final response = await handler(Request(
        'POST',
        Uri.parse('http://localhost/api/projects'),
        body: 'not json',
        headers: {'content-type': 'application/json'},
      ));
      expect(response.statusCode, 400);
    });

    test('POST with incomplete payload returns 400', () async {
      final response = await request('POST', '/api/projects', body: {'title': 'x'});
      expect(response.statusCode, 400);
    });
  });

  test('GET /api returns the full portfolio', () async {
    final response = await request('GET', '/api');
    expect(response.statusCode, 200);
    final data = await jsonOf(response);
    expect(data['profile']['firstName'], 'Ran');
    expect((data['stats'] as List).length, 3);
    expect((data['projects'] as List).length, 6);
    expect((data['skills'] as List).length, 8);
    expect((data['experiences'] as List).length, 4);
    expect((data['education'] as List).length, 5);
    expect((data['contacts'] as List).length, 4);
  });

  test('skills, experiences, education and contacts are listable', () async {
    for (final path in ['/api/skills', '/api/experiences', '/api/education', '/api/contacts']) {
      final response = await request('GET', path);
      expect(response.statusCode, 200);
      final list = jsonDecode(await bodyOf(response)) as List<dynamic>;
      expect(list, isNotEmpty);
    }
  });

  test('unknown route returns 404', () async {
    final response = await request('GET', '/nope');
    expect(response.statusCode, 404);
  });

  test('OPTIONS includes CORS headers', () async {
    final response = await request('OPTIONS', '/api/projects');
    expect(response.statusCode, 200);
    expect(response.headers['access-control-allow-origin'], '*');
  });
}
