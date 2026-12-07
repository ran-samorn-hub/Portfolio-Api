const { COLLECTIONS, getData, options, send, methodNotAllowed } = require('./lib');

module.exports = (req, res) => {
  if (req.method === 'OPTIONS') return options(res);
  if (req.method !== 'GET') return methodNotAllowed(res);

  const path = req.query.path;
  const segments = Array.isArray(path)
    ? path
    : String(path || '')
        .split('/')
        .filter(Boolean);

  if (segments.length === 0) return send(res, 404, { error: 'Not found' });

  if (segments[0] === 'health') {
    return send(res, 200, { status: 'ok', time: new Date().toISOString() });
  }

  if (segments[0] === 'profile' && segments.length === 1) {
    return send(res, 200, getData().profile);
  }

  if (segments.length === 1) {
    const [collection] = segments;
    if (!COLLECTIONS.includes(collection)) return send(res, 404, { error: 'Not found' });
    return send(res, 200, getData()[collection]);
  }

  if (segments.length === 2) {
    const [collection, id] = segments;
    if (!COLLECTIONS.includes(collection)) return send(res, 404, { error: 'Not found' });
    const item = (getData()[collection] || []).find((entry) => entry.id === id);
    if (item == null) return send(res, 404, { error: 'Not found' });
    return send(res, 200, item);
  }

  return send(res, 404, { error: 'Not found' });
};
