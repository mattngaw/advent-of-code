let day = 0

let part1 (input : string) : string =
  Input.lines input
  |> List.map (fun line -> Input.ints line |> List.fold_left ( + ) 0)
  |> List.fold_left ( + ) 0
  |> string_of_int

let part2 (input : string) : string =
  Input.non_empty_lines input |> List.length |> string_of_int
