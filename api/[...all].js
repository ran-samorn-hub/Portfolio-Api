const { options, send } = require('./lib');

module.exports = (req, res) => {
  if (req.method === 'OPTIONS') return options(res);
  return send(res, 404, { error: 'Not found' });
};
