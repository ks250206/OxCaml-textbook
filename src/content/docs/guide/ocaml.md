---
title: 03 · OCamlの基礎を一気に読む
---

関数の最後の式が戻り値です。`let` は束縛、`let rec` は再帰、`match` はパターンで分岐します。整数の `+` と浮動小数点の `+.` は別です。

~~~ocaml
type state = Pending | Measured of float | Rejected of string

let format = function
  | Pending -> "pending"
  | Measured r -> Printf.sprintf "%.1f ohm" r
  | Rejected why -> "rejected: " ^ why

let mean xs =
  let sum, n =
    List.fold_left (fun (sum, n) x -> (sum +. x, n + 1)) (0., 0) xs
  in
  if n = 0 then None else Some (sum /. float_of_int n)
~~~

`option` は値の有無に、`result` は失敗理由を返すときに向いています。例えば厚みが無いなら `None`、厚みが負なら理由を持つ `Error`。欠損を0で代用すると集計が静かに壊れます。

## モジュール境界で単位を守る

~~~ocaml
module Conductivity : sig
  val of_geometry :
    thickness_cm:float -> area_cm2:float -> resistance_ohm:float
    -> (float, string) result
end = struct
  let of_geometry ~thickness_cm ~area_cm2 ~resistance_ohm =
    let positive x = Float.is_finite x && x > 0. in
    if List.for_all positive [thickness_cm; area_cm2; resistance_ohm]
    then
      let sigma = thickness_cm /. (area_cm2 *. resistance_ohm) in
      if positive sigma then Ok sigma else Error "算出値が表現範囲外"
    else Error "厚み・面積・抵抗は有限の正数"
end
~~~

ここではラベル名が単位を示しますが、cmとmmの混同までは型で検出しません。実アプリでは `Length_cm.t` のような抽象型を `.mli` で公開し、変換を入口へ寄せる方法があります。

[OCaml公式マニュアル](https://ocaml.org/manual/)
