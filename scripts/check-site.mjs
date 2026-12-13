import assert from 'node:assert/strict';
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { join } from 'node:path';

const base = '/OxCaml-textbook';
const pages = ['why','setup','ocaml','modes','locality','kinds','unboxed',
  'performance','parallel','capsules','migration','project','exercises','reference'];
const read = (path) => readFileSync(join('dist', path, 'index.html'), 'utf8');
const home = read('');
assert.match(home, /lang="ja"/);
assert.ok(home.includes(base + '/guide/why/'));
assert.ok(home.includes(base + '/guide/project/'));
assert.ok(read('guide/project').includes('合成EIS'));
assert.equal((read('guide/exercises').match(/<summary>/g) ?? []).length, 6);
for (const path of ['', ...pages.map((p) => 'guide/' + p)]) {
  const html = read(path);
  assert.match(html, /lang="ja"/);
  for (const [, url] of html.matchAll(/(?:href|src)="(\/[^"?#]*)/g)) {
    if (url.startsWith('//')) continue;
    assert.ok(url.startsWith(base + '/'), 'Missing Pages base: ' + url);
    const localPath = decodeURI(url.slice(base.length + 1));
    assert.ok(existsSync(join('dist', localPath)), 'Broken internal link: ' + url);
  }
}
assert.ok(readdirSync('dist').includes('_astro'));
assert.ok(readFileSync('README.md', 'utf8').includes('https://ks250206.github.io' + base + '/'));
console.log('Verified landing page, 14 chapters, 6 solutions, Pages paths, and README URL.');
