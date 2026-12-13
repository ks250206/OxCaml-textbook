let swap (pair : #(float# * int)) : #(int * float#) =
  let #(f, i) = pair in
  #(i, f)
let values () = swap #(#3.5, 42)
type point = #{ amplitude : float#; sequence : int }
let make sequence = #{ amplitude = #0.25; sequence }
let sequence p = p.#sequence
let () = let #(n, _f) = values () in assert (n = 42 && sequence (make 9) = 9)
