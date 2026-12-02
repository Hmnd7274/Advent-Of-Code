let input = "2026/D2/ex.txt" |> open_in |> In_channel.input_lines |> List.hd |> String.to_seq |> List.of_seq

let prt b = if b then 1 else 0

let calc () =
  let arr = "roygbvroygbv" |> String.to_seq |> Array.of_seq in
  let table = Hashtbl.create 10 in
  let memoize a b =
    let ida, idb = ref (-1), ref (-1) in
    for i = 0 to Array.length arr - 1 do (
      if arr.(i) = a && !ida = -1 then ida := i;
      if arr.(i) = b && !idb = -1 && !ida <> -1 && i > !ida then
        idb := i
    ) done;
    Hashtbl.add table (a,b) (!idb - !ida)
  in
  let rec ans a l =
    match l with
    |[] -> 0
    |t::q ->
      if not (Hashtbl.mem table (a,t)) then
        memoize a t;
      ans t q + Hashtbl.find table (a,t)
  in
  ans 'r' input

let _ = calc ()