# Portfolio API

REST API serving portfolio data (profile, stats, projects, skills, experiences, education, contacts).

- **Local/dev** — Dart [Shelf](https://pub.dev/packages/shelf) server with full CRUD (`bin/server.dart`)
- **Production** — Node serverless functions in `api/` (read-only), deployable to Vercel

## Endpoints

| Method | Path | Description |
| --- | --- | --- |
| GET | `/api` | Full portfolio dump |
| GET | `/api/health` | Health check |
| GET | `/api/profile` | Profile |
| PUT | `/api/profile` | Replace profile (local only) |
| GET/POST | `/api/{stats,projects,skills,experiences,education,contacts}` | List / create (local) |
| GET/PUT/DELETE | `/api/{collection}/{id}` | Read / update / delete by id (local) |

Icons are serialized as Material icon code points in hex (e.g. `"e871"` = dashboard).

## Running locally (Dart, full CRUD)

```
$ dart run bin/server.dart
Server listening on port 8080

$ curl http://localhost:8080/api/projects/1
```

Tests:

```
$ dart test
```

Print the seed data as JSON:

```
$ dart run bin/portfolio_data.dart
```

## Deploying to Vercel (read-only)

The `api/` folder is plain Node — no build step, no dependencies. From the repo root:

```
$ npx vercel        # first time: link to your account, framework detection can stay "Other"
$ npx vercel --prod
```

- `GET /api`, `/api/health`, `/api/profile`, `/api/<collection>`, `/api/<collection>/<id>` work in production
- `POST/PUT/DELETE` return `405` (serverless instances are stateless — mutations only work on the local Dart server)

### Updating the production data

Edit the seed in `lib/src/models.dart` / `lib/src/project.dart`, then regenerate the JSON the Vercel functions serve:

```
$ dart run bin/portfolio_data.dart > api/data/portfolio.json
$ npx vercel --prod
```

## Project layout

```
bin/server.dart          Dart Shelf server (local/dev, full CRUD)
bin/portfolio_data.dart  Prints the full seed JSON
lib/src/models.dart      Profile, Stat, PortfolioData (pure data)
lib/src/project.dart     Project, Skill, Experience, Education, ContactItem
lib/src/icondata.dart    IconData + Material Icons
lib/src/store.dart       In-memory store, seeded from PortfolioData
lib/src/routes.dart      Routes + all JSON (de)serialization
api/                     Vercel serverless functions (read-only production API)
```
