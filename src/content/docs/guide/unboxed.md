---
title: 07 · float#と非ボックス化積
---

非ボックス化は「個々の値や積を箱へのポインタで受け渡さない」選択です。通常の `float` でもコンパイラが最適化したり、浮動小数点配列で密な表現を使ったりします。まず基準を測りましょう。

~~~ocaml
let swap (pair : #(float# * int)) : #(int * float#) =
  let #(f, i) = pair in
  #(i, f)
let values () = swap #(#3.5, 42)
~~~

`#(...)` は非ボックス化タプル、`#3.5` は `float#` リテラルです。通常のタプルとの違いは外側の積の表現。要素が文字列なら文字列自体が非ボックス化されるわけではありません。

~~~ocaml
type point = #{ amplitude : float#; sequence : int }
let make sequence = #{ amplitude = #0.25; sequence }
let sequence p = p.#sequence
~~~

## どこまで置き換えるか

公開APIでは扱いやすいOCaml標準型を維持し、専用算術はホットループ内に閉じると移行しやすくなります。`Float_u` などはコンパイラやライブラリとの組み合わせに依存するため、型だけでなく利用するモジュールを確認してください。`or_null` は対応するkindに対する選択肢で、任意の非ボックス化数を入れる万能な `option` ではありません。

[非ボックス化型の公式入門](https://oxcaml.org/documentation/unboxed-types/intro/)
