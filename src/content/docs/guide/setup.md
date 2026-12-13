---
title: 02 · インストールと最初の実行
---

既存のOCamlを上書きせず、opamの別switchに入れます。Linuxはglibc環境、WindowsならWSL 2を選びます。macOS/Arm64を含め、機能ごとの制限は公式ページを確認してください。

~~~bash
opam update --all
opam switch create 5.2.0+ox --repos ox=git+https://github.com/oxcaml/opam-repository.git,default
eval "$(opam env --switch 5.2.0+ox)"
opam install dune
ocamlopt -version
opam switch show
~~~

`5.2.0+ox` は公式導入例です。同じswitch名でも取得時点でパッケージの組み合わせは変わり得るので、再現用には `opam list --installed` や `opam switch export ox-switch.export` を記録します。OCaml LSPが通常版を参照する場合は、エディタを同じopam環境から起動します。

## 最小のDuneプロジェクト

~~~scheme
; dune-project
(lang dune 3.0)
(name ox_first)
~~~

~~~scheme
; dune
(executable (name main))
~~~

~~~ocaml
(* main.ml *)
let () = Printf.printf "sigma = %.3g S/cm\n" (0.10 /. (50.0 *. 1.0))
~~~

~~~bash
dune exec ./main.exe
# sigma = 0.002 S/cm
~~~

最初は追加拡張のフラグなしで始めます。コンパイルが通らなければ、まず `command -v ocamlopt` と `opam switch show` を確認。拡張の構文だけが通らない場合は、コンパイラの取り違えか、その拡張の有効範囲を切り分けます。`-extension-universe beta` は必要な実験だけに閉じ込めます。

[公式インストール手順・既知の制約](https://oxcaml.org/get-oxcaml/)
