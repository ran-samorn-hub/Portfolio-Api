const fs = require('fs');
const path = require('path');

const COLLECTIONS = ['stats', 'projects', 'skills', 'experiences', 'education', 'contacts'];

const CORS = {
  'access-control-allow-origin': '*',
  'access-control-allow-methods': 'GET, POST, PUT, DELETE, OPTIONS',
  'access-control-allow-headers': 'content-type',
};

let cache;

function getData() {
  if (!cache) {
    const raw = fs.readFileSync(path.join(__dirname, 'data', 'portfolio.json'), 'utf8');
    cache = JSON.parse(raw);
  }
  return cache;
}

function options(res) {
  for (const [key, value] of Object.entries(CORS)) res.setHeader(key, value);
  res.status(200).end();
}

function send(res, status, body) {
  for (const [key, value] of Object.entries(CORS)) res.setHeader(key, value);
  res.setHeader('content-type', 'application/json; charset=utf-8');
  res.status(status).end(JSON.stringify(body));
}

function methodNotAllowed(res) {
  return send(res, 405, {
    error:
      'Method not allowed. The Vercel deployment is read-only; ' +
      'use the local Dart server (dart run bin/server.dart) for POST/PUT/DELETE.',
  });
}

module.exports = { COLLECTIONS, CORS, getData, options, send, methodNotAllowed };
