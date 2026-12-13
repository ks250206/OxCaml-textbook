---
title: 05 · localとstack_：逃げない値を設計する
---

`@ local` は値を借りて消費する境界を書きます。`stack_` はその直後の割り当てを局所化するよう要求します。前者は呼び出しの約束、後者は生成点の約束です。

~~~ocaml
type point = { x : int; y : int }
let norm2 (p @ local) = (p.x * p.x) + (p.y * p.y)

let squared_distance x y =
  let p = stack_ { x; y } in
  let result = norm2 p in
  result

let () = assert (squared_distance 3 4 = 25)
~~~

最後の行を単に `norm2 p` にすると末尾呼び出しになります。末尾呼び出しでは呼び出し元の領域が先に終了するため、その領域にある `p` は渡せません。ここでは呼び出し結果をいったん束縛し、局所レコードではなく計算した整数を返します。

次は意図的な失敗例です。

~~~ocaml
type point = { x : int; y : int }
let wrong x y =
  let p = stack_ { x; y } in
  p
~~~

直すなら、レコードが必要なAPIでは普通に `{ x; y }` を返します。欲しいのが数値だけなら局所レコードをその場で消費します。

## よくある見落とし

- `stack_` は浅い指定。レコードの各フィールドを作る式まで再帰的には変えません。
- 関数を返す場合、そのクロージャが局所値を捕捉していれば間接的にも逃げます。
- 一時値が局所でも、関数全体の割り当てがゼロになるとは限りません。
- サイズが大きい・反復の寿命が長いときは、局所化を機械的に適用しません。

[公式・局所割り当て](https://oxcaml.org/documentation/stack-allocation/intro/)
