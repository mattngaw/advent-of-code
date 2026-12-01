open Aoc

let example = ""

let test_part1 () =
  Alcotest.(check string) "day01 part1" "TODO" (Day01.part1 example)

let test_part2 () =
  Alcotest.(check string) "day01 part2" "TODO" (Day01.part2 example)

let suite =
  ( "day01"
  , [ Alcotest.test_case "part1 example" `Quick test_part1
    ; Alcotest.test_case "part2 example" `Quick test_part2 ] )
