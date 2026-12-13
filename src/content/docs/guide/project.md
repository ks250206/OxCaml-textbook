---
title: 12 · 実践：合成EISを生成してピークを検査する
---

抵抗と容量の並列枝に直列抵抗を加えたモデルです。合成データで入出力・符号・帯域を確認し、実測解析に持ち込む前の回帰テストにします。

`Z(f) = Rs + Rp / (1 + j f/fp)`、理想RCなら `fp = 1/(2πRpC)` です。虚部は容量性なら負。CSVには符号付きの虚部を残し、Nyquist表示にするときだけ符号を反転します。

~~~ocaml
type point = { hz : float; re_ohm : float; im_ohm : float }
let point ~rs ~rp ~peak_hz hz =
  let q = hz /. peak_hz in
  let term = rp /. (1. +. q *. q) in
  { hz; re_ohm = rs +. term; im_ohm = -. (q *. term) }
~~~

[実行用の全ソース](https://github.com/ks250206/OxCaml-textbook/blob/main/examples/eis.ml) は入力検証、直列の基準モデル、CSV出力、帯域の三点チェックを含みます。追加ライブラリは不要です。

~~~bash
cd examples
ocamlopt -o eis.exe eis.ml
./eis.exe --test
./eis.exe 20e6 > clipped.csv
./eis.exe 800e6 > wide.csv
~~~

20 MHzまででは `−Im Z` の最大が観測帯域端にあり、頂点は挟めていません。800 MHzまででは理想モデルのピーク近傍を両側からサンプリングでき、最大は内部点になります。出力は合成データで、実測装置がその周波数を測れることや実材料に単一RCが当てはまることは示しません。

## OxCamlで次に試す変更

- CSV境界はそのままに、1点ごとに作る中間レコードを局所にし、消費する関数の引数を `@ local` にする。
- 実部・虚部を非ボックス化積で渡す専用カーネルと比較。文字列フォーマットの時間・割り当てを除き、計算だけの差を測る。
- 異なる合成ケースを並列化するなら、ワーカー別の結果を順序付きで回収。単一スイープを細かく割りすぎない。

このサンプルはフィッタではありません。モデルが返す `fp` と、測定点に現れた最大値と、ノイズを含む実測で頂点を確認した判断を区別します。
