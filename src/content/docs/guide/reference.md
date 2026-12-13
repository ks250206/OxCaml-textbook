---
title: 14 · 早見表と一次資料
---

| 局面 | まず確認 |
| --- | --- |
| 通常版との切替 | `opam switch show`, `ocamlopt -version`, エディタの環境 |
| 逃げる値 | `@ local`, `stack_`, 返り値・クロージャ・可変ストレージ |
| 型引数エラー | kind上界、`value` 要件、box/unbox境界 |
| 並列アクセス | `portable`, contention、共有可変状態、結合契約 |
| 最適化 | 数値の一致、時間と割り当てを別計測、`[@zero_alloc]` |
| 配布 | 対応アーキテクチャ、外部ライブラリとPPX、拡張の有効化 |

## 公式資料への入口

- [OxCamlの設計目標](https://oxcaml.org/)・[インストール](https://oxcaml.org/get-oxcaml/)
- [モード構文](https://oxcaml.org/documentation/modes/syntax/)・[モード仕様](https://oxcaml.org/documentation/modes/reference/)
- [局所割り当て仕様](https://oxcaml.org/documentation/stack-allocation/reference/)・[Kind](https://oxcaml.org/documentation/kinds/intro/)
- [非ボックス化型](https://oxcaml.org/documentation/unboxed-types/intro/)・[並列チュートリアル](https://oxcaml.org/documentation/tutorials/intro-to-parallelism-part-1/)
- [OCamlマニュアル](https://ocaml.org/manual/)・[Duneドキュメント](https://dune.readthedocs.io/)

基本構文と独自拡張は別の寿命で変わります。運用に載せる前は、実際のswitchでサンプルが成功することと、意図した誤用が拒否されることを確認してください。
