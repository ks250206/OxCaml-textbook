# OxCaml 実践入門

**[日本語参考書を読む（GitHub Pages）](https://ks250206.github.io/OxCaml-textbook/)**

OCamlの基礎から、モード、局所割り当て、kindと非ボックス化、並列処理まで。合成EISデータを使った実践例と解答付き演習を収録しています。Jane Streetの公式ドキュメントを参照した非公式の日本語参考書です。

## ローカルで読む

Node.js 24を推奨します。

```sh
npm ci
npm run dev
# http://localhost:4321/OxCaml-textbook/
npm run build
npm test
```

Starlightの本文は `src/content/docs/`、実行用のOCaml例は `examples/` にあります。ビルド成果物 `dist/` はGit管理せず、GitHub ActionsのPagesデプロイでのみ使います。

## OCamlサンプル

```sh
sh scripts/check-examples.sh
```

通常のOCamlでも動くEIS例は `OCAMLOPT=ocamlopt` を使用します（デフォルト）。OxCamlのswitch内では `CHECK_OXCAML=1 sh scripts/check-examples.sh` で局所割り当ての成功例と拒否例も確認できます。

## 出典

- [OxCaml公式ドキュメント](https://oxcaml.org/documentation/)
- [OCaml公式マニュアル](https://ocaml.org/manual/)
