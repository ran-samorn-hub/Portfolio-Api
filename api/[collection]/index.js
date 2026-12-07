const { COLLECTIONS, getData, options, send, methodNotAllowed } = require('../lib');

module.exports = (req, res) => {
  const { collection } = req.query;
  if (!COLLECTIONS.includes(collection)) {
    return send(res, 404, { error: 'Not found' });
  }
  if (req.method === 'OPTIONS') return options(res);
  if (req.method !== 'GET') return methodNotAllowed(res);
  return send(res, 200, getData()[collection]);
};
