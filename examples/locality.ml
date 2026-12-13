type point = { x : int; y : int }
let norm2 (p @ local) = (p.x * p.x) + (p.y * p.y)
let squared_distance x y =
  let p = stack_ { x; y } in
  let result = norm2 p in
  result
let () = assert (squared_distance 3 4 = 25)
