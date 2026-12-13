import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
  site: 'https://ks250206.github.io',
  base: '/OxCaml-textbook',
  integrations: [starlight({
    title: 'OxCaml 実践入門',
    description: 'OCamlを土台に、割り当て・値の表現・並列実行を型で制御する。',
    defaultLocale: 'root',
    locales: { root: { label: '日本語', lang: 'ja' } },
    customCss: ['./src/styles/theme.css'],
    social: [{ icon: 'github', label: 'GitHub', href: 'https://github.com/ks250206/OxCaml-textbook' }],
    editLink: { baseUrl: 'https://github.com/ks250206/OxCaml-textbook/edit/main/' },
    sidebar: [
      { label: 'I · 土台', items: ['guide/why', 'guide/setup', 'guide/ocaml'] },
      { label: 'II · 割り当てと表現', items: ['guide/modes', 'guide/locality', 'guide/kinds', 'guide/unboxed', 'guide/performance'] },
      { label: 'III · 並列と設計', items: ['guide/parallel', 'guide/capsules', 'guide/migration'] },
      { label: 'IV · 実践', items: ['guide/project', 'guide/exercises', 'guide/reference'] },
    ],
  })],
});
