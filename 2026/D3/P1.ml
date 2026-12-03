let input = "2026/D3/ex.txt" |> open_in |> In_channel.input_lines |> Array.of_list

let prtgrille itop jleft ibot jright =
  Array.iteri (fun y s -> print_newline (); String.iteri (fun w c ->
    if (y = itop && (w = jleft || w = jright))
      || (y = ibot && (w = jleft || w = jright)) then
        print_char '@'
    else
      print_char c
    ) s) input;
  print_newline ()

let calc () =
  let n = Array.length input in
  let m = String.length input.(0) in
  let ans = ref 0 in
  for i = 0 to n - 1 do
    for j = 0 to m - 1 do
      if input.(i).[j] = '#' then (
        for dist = 1 to n - 1 - i do
          let isquare = i + dist in
          let jsquare = j + dist in
          if isquare < n && jsquare < m then (
            if input.(isquare).[j] = '#' && input.(i).[jsquare] = '#' && input.(isquare).[jsquare] = '#' then (
              ans := !ans + 1
            )
          )
        done
      )
    done
  done;
  print_newline (); print_int !ans; print_newline ()

let _ = calc ()