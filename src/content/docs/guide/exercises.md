---
title: 13 · 解答付き演習
---

まず予想を書き、次にコンパイラや出力で確かめます。

### 1. 欠損と異常を分ける
厚みが欠損、負の厚みが記録、正常の三つをAPIで区別するには？

<details><summary>解答</summary>
欠損を正常な状態の一つとするなら <code>(float option, string) result</code>。<code>Ok None</code>、<code>Error …</code>、<code>Ok (Some x)</code> に分けられる。欠損も不正なら理由付きの直和型で失敗を区別する。
</details>

### 2. 局所値をクロージャに入れる
`stack_` で確保した点を、後で座標を計算するクロージャに入れて返せる？

<details><summary>解答</summary>
その点が捕捉されたままなら領域から逃げる。点を普通にヒープに置くか、点から必要な即値だけ先に取り出して捕捉する。
</details>

### 3. float#を普通のコンテナへ入れる
`float# option` が拒否されたとき、何を調べる？

<details><summary>解答</summary>
optionの型引数が求めるkindとfloat#のlayoutを比べる。境界で通常のfloatに変換するのが最初の選択肢。or_nullに置き換えるだけで解決するとは限らない。
</details>

### 4. 並列の総和
共有 `ref` で計測行の総和を取る実装をどう変える？

<details><summary>解答</summary>
各ワーカーは独立した部分和を返し、親が結合する。再現性が必要なら分割と結合順を決める。誤差は直列の基準と比較する。
</details>

### 5. ピークは測れたか
フィットは400 MHzを返したが、測定は20 MHzまでで残差も小さい。

<details><summary>解答</summary>
400 MHzは帯域外の推定。小残差は観測した部分がよく合うことしか示さない。実測の両側フランク、再測定と治具の検証を分けて考える。
</details>

### 6. 速さの比較
非ボックス化版だけCSV出力を省いたら、どんな結論が言える？

<details><summary>解答</summary>
全体の所要時間が違っても、その差を非ボックス化に帰属できない。同じ出力契約で測るか、両版からI/Oを除外し、計算のみを比較する。
</details>
