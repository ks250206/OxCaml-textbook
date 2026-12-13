type point = { hz : float; re_ohm : float; im_ohm : float }

let positive x = Float.is_finite x && x > 0.

let point ~rs ~rp ~peak_hz hz =
  (* Algebra equivalent to Rs + Rp/(1+j*q), evaluated on a bounded demo grid. *)
  let q = hz /. peak_hz in
  let term = rp /. (1. +. q *. q) in
  { hz; re_ohm = rs +. term; im_ohm = -. (q *. term) }

let sweep ~min_hz ~max_hz ~n =
  if not (positive min_hz && positive max_hz && max_hz > min_hz && n >= 3)
  then invalid_arg "expected 0 < min_hz < max_hz and n >= 3";
  Array.init n (fun i ->
    let hz =
      if i = 0 then min_hz else if i = n - 1 then max_hz else
      let x = float_of_int i /. float_of_int (n - 1) in
      exp (log min_hz +. x *. (log max_hz -. log min_hz))
    in
    point ~rs:2. ~rp:18. ~peak_hz:400e6 hz)

let sampled_maximum points =
  let best = ref 0 in
  for i = 1 to Array.length points - 1 do
    if points.(i).im_ohm < points.(!best).im_ohm then best := i
  done;
  let i = !best in
  let p = points.(i) in
  if i = 0 || i = Array.length points - 1
     || points.(i - 1).im_ohm <= p.im_ohm
     || points.(i + 1).im_ohm <= p.im_ohm
  then `Not_bracketed p.hz
  else `Interior_sample p.hz

let test () =
  let close x y = abs_float (x -. y) < 1e-9 in
  let apex = point ~rs:2. ~rp:18. ~peak_hz:400e6 400e6 in
  assert (close apex.re_ohm 11. && close apex.im_ohm (-9.));
  let grid max_hz = sweep ~min_hz:1e6 ~max_hz ~n:81 in
  assert (sampled_maximum (grid 20e6) = `Not_bracketed 20e6);
  (match sampled_maximum (grid 800e6) with
   | `Interior_sample hz -> assert (hz > 360e6 && hz < 440e6)
   | `Not_bracketed _ -> failwith "expected an interior sample");
  assert (try ignore (grid 0.); false with Invalid_argument _ -> true);
  print_endline "EIS checks passed"

let () =
  if Array.length Sys.argv <> 2 then
    (prerr_endline "usage: eis.exe <maximum frequency in Hz | --test>"; exit 2)
  else if Sys.argv.(1) = "--test" then test ()
  else match float_of_string_opt Sys.argv.(1) with
  | Some max_hz when Float.is_finite max_hz && max_hz > 1e6 && max_hz <= 1e12 ->
    let pts = sweep ~min_hz:1e6 ~max_hz ~n:81 in
    (match sampled_maximum pts with
     | `Not_bracketed hz -> Printf.eprintf "synthetic: no bracketed apex; maximum at %.7g Hz\n" hz
     | `Interior_sample hz -> Printf.eprintf "synthetic: interior sampled maximum at %.7g Hz\n" hz);
    print_endline "frequency_hz,real_ohm,imag_ohm";
    Array.iter (fun p -> Printf.printf "%.12g,%.12g,%.12g\n" p.hz p.re_ohm p.im_ohm) pts
  | _ -> prerr_endline "maximum frequency must be > 1e6 and <= 1e12 Hz"; exit 2
