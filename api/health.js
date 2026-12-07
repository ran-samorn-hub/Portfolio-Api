const { options, send, methodNotAllowed } = require('./lib');

module.exports = (req, res) => {
  if (req.method === 'OPTIONS') return options(res);
  if (req.method !== 'GET') return methodNotAllowed(res);
  return send(res, 200, { status: 'ok', time: new Date().toISOString() });
};
