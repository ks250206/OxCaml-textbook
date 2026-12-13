---
title: 09 · portableとデータ競合
---

並行性は複数の仕事の進行を組み立てる話、並列性は実際に複数のコアで進める話です。競合（data race）は同じメモリ位置に並行アクセスして少なくとも一方が書き込み、同期がないときに起こります。結果が実行順で変わる問題すべてを意味するわけではありません。

## 可搬性と競合は別軸

`portable` は値を別の実行領域へ渡す際の性質です。関数がどんな値を捕捉するかも関係します。`contended` 側では、共有し得る値に対して無条件で可変フィールドへアクセスできるとは限りません。可搬なことと自由に書き換えられることを混同しないのが大事です。

標準OCamlの `Domain` を使った次の例は、構造を考えるための基準実装です。このAPI単体がOxCamlの可搬性を検査する例ではありません。

~~~ocaml
let sum_parts xs ys =
  let left = Domain.spawn (fun () -> List.fold_left ( + ) 0 xs) in
  let right = List.fold_left ( + ) 0 ys in
  Domain.join left + right
~~~

ランナーをOxCamlの `Parallel` に替える場合は、公式チュートリアルのrunnerやライブラリ版に合わせます。まず入力は変更しない、ワーカーごとの累積値を返す、最後に親が結合する、の順に設計すると共有の必要性が減ります。共有の `ref` に加算する方式をそのまま並列にしません。

## 数値処理での落とし穴

浮動小数点の加算順は答えに影響します。ワーカー数を変えても再現しやすいように分割と木の結合順を決め、直列値と許容誤差で比較します。小さい配列では並列の実行管理コストの方が大きくなります。

[公式・並列のチュートリアル](https://oxcaml.org/documentation/tutorials/intro-to-parallelism-part-1/)

## OxCamlのfork/join境界

```ocaml
let compare_squares (par : Parallel.t) x y =
  let #(a, b) =
    Parallel.fork_join2 par
      (fun _ -> x * x)
      (fun _ -> y * y)
  in
  Int.compare a b
```

`par` は呼び出し側のスケジューラから受け取ります。この断片にはライブラリ `parallel` が必要です。二つの仕事は独立した整数しか捕捉しません。公式チュートリアルの直列スケジューラでまず正しさを見て、実際の並列スケジューラで粒度と時間を測ります。この小さい例そのものを高速化するメリットはありません。
