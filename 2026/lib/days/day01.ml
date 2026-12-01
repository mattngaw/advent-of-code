let day = 1

module IntMap = Map.Make (Int)

let solve (cmp : int -> int -> int) (input : string) : string =
  let f (counts : int IntMap.t) (id : int) =
    IntMap.update id (fun c -> Some (Option.value ~default:0 c + 1)) counts
  in
  Input.lines input
  |> List.map int_of_string
  |> List.fold_left f IntMap.empty
  |> IntMap.to_list
  |> List.sort (fun (_, v1) (_, v2) -> cmp v1 v2)
  |> List.take 3
  |> List.map fst
  |> List.fold_left ( * ) 1
  |> string_of_int

let part1 : string -> string = solve (fun v1 v2 -> Int.compare v2 v1)

let part2 : string -> string = solve (fun v1 v2 -> Int.compare v1 v2)
