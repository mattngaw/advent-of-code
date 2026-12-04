let day = 3
let ( >> ) f g x = g (f x)

let build_map input =
  Input.lines input
  |> List.map (fun row ->
      String.to_seqi row
      |> Seq.filter_map (fun (j, c) -> if c = '#' then Some j else None)
      |> Array.of_seq)
  |> Array.of_list

let part1 (input : string) : string =
  let map = build_map input in
  let check_square i j j' =
    let k = j' - j in
    let i' = i + k in
    i' < Array.length map
    &&
    let row' = map.(i') in
    Array.mem j row' && Array.mem j' row'
  in
  let count = ref 0 in
  Array.iteri
    (fun i row ->
      Array.iteri
        (fun pos j ->
          for next_pos = pos + 1 to Array.length row - 1 do
            let j' = row.(next_pos) in
            if check_square i j j' then incr count
          done)
        row)
    map;
  string_of_int !count

let part2 (input : string) : string =
  let map = build_map input in
  let check_square i i' j j' =
    let di = i' - i in
    let dj = j' - j in
    let i'' = i' + dj in
    let j'' = j' - di in
    let i''' = i'' - di in
    let j''' = j'' - dj in
    0 <= i''
    && i'' < Array.length map
    && 0 <= j''
    && j'' < Array.length map
    && 0 <= i'''
    && i''' < Array.length map
    && 0 <= j'''
    && j''' < Array.length map
    &&
    let row'' = map.(i'') in
    let row''' = map.(i''') in
    Array.mem j'' row'' && Array.mem j''' row'''
  in
  let count = ref 0 in
  Array.iteri
    (fun i row ->
      Array.iter
        (fun j ->
          for i' = i to Array.length map - 1 do
            let row' = map.(i') in
            match Array.find_index (fun pos' -> pos' > j) row' with
            | None -> ()
            | Some pos' ->
                for next_pos' = pos' to Array.length row' - 1 do
                  let j' = row'.(next_pos') in
                  if check_square i i' j j' then incr count
                done
          done)
        row)
    map;
  string_of_int !count
