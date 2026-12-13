---
title: 06 · kindとlayout：表現を表す型の型
---

モードが「この値の使い方」を表す一方、kindは「この型の値に成り立つ表現やモード上の性質」を記述します。layoutはkindの表現に関する側面です。

| 表現に関する語 | 読み方 |
| --- | --- |
| `value` | 従来のOCaml値と互換の区分。ヒープポインタに限らずタグ付き即値も含む |
| `immediate` | ポインタでないOCaml即値。通常の `int` が代表例 |
| `float64` | `float#` の非ボックス化64ビット浮動小数点表現 |
| `bits32`, `bits64` | 非ボックス化整数などの表現 |
| `float64 & bits32` | 異なる表現を並べた積 |
| `any` | 表現を特定しない上界。これだけでは値をどう受け渡すか実装できない |

~~~ocaml
let keep_immediate (type a : immediate) (x : a) = x
(* a が int とは限らない。 *)
~~~

上はkind制約と型の違いを見るための例です。通常の多相コンテナに `float#` を入れて失敗したときは、型名より、型引数に許されたkindを読みます。

修正は境界でboxする、非ボックス化に対応した専用コンテナに替える、あるいは処理全体を専用化する、の三つが代表的です。必要な変換回数も設計の一部です。

[Kind入門](https://oxcaml.org/documentation/kinds/intro/) · [Kindの構文](https://oxcaml.org/documentation/kinds/syntax/)
