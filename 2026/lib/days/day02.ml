let day = 2

module CharMap = Map.Make (Char)

let colormap : char -> int = function
  | 'r' -> 0
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | _ -> failwith "invalid instruction"

let distance (i : char) (j : char) =
  let i' : int = colormap i in
  let j' : int = colormap j in
  j' - i' + if j' > i' then 0 else 6

let part1 (input : string) : string =
  let f : char * int -> char -> char * int =
   fun (i, d) j -> (j, distance i j + d)
  in
  String.trim input |> String.fold_left f ('r', 0) |> snd |> string_of_int

let part2 (input : string) : string =
  let f : int CharMap.t -> char -> int CharMap.t =
   fun m c -> CharMap.update c (fun i -> Some (Option.value ~default:0 i + 1)) m
  in
  let m : int CharMap.t =
    String.trim input |> String.fold_left f CharMap.empty
  in
  let g : char * int -> char -> char * int =
   fun (i, d) j ->
    let c : int =
      match CharMap.find_opt j m with
      | None -> 0
      | Some c' -> c'
    in
    if c = 0 then (i, d) else (j, distance i j + ((c - 1) * 6) + d)
  in
  String.fold_left g ('r', 0) "rvbgyo" |> snd |> string_of_int
