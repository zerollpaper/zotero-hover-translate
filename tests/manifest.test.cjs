const {test} = require('node:test');
const assert = require('node:assert/strict');
const manifest = require('../manifest.json');
test('the manifest supports Zotero 10 and 11 and keeps the local plugin identity', () => {
  const app = manifest.applications.zotero;
  for (const key of ['id', 'strict_max_version']) assert.ok(app[key], key);
  assert.match(app.id, /^[a-z0-9._-]*@[a-z0-9._-]+$/i);
  assert.equal(app.update_url, 'https://hover-translate.invalid/updates.json', 'Zotero requires update_url; reserved .invalid prevents upstream auto-updates');
  assert.equal(app.strict_min_version, '10.0');
  assert.equal(app.strict_max_version, '11.*');
  assert.equal(manifest.version, require('../package.json').version);
});
