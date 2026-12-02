let input = "2026/D1/pzl.txt" |> open_in |> In_channel.input_lines |> (List.map (fun a -> int_of_string a))

let calc () =
  let count = Hashtbl.create (List.length input) in
  List.iter (fun a -> 
    match Hashtbl.find_opt count a  with
    |None -> Hashtbl.add count a 1
    |Some(x) -> Hashtbl.replace count a (x+1)
    ) input;
  let arr = Hashtbl.to_seq count |> Array.of_seq in
  Array.sort (fun (a,i) (b,j) -> j-i) arr;
  arr

let p1 =
  let arr = calc () in
  let ans = ref 1 in
  for i = 0 to 2 do
    ans := !ans * fst arr.(i)
  done;
  print_newline (); print_int !ans; print_newline ()

let p2 =
  let arr = calc () in
  let n = Array.length arr in
  let ans = ref 1 in
  for i = n - 1 downto n - 3 do
    ans := !ans * fst arr.(i)
  done;
  print_newline (); print_int !ans; print_newline ()