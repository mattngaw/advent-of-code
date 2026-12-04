open Aoc

let example = ""

let test_part1 () =
  Alcotest.(check string) "day03 part1" "TODO" (Day03.part1 example)

let test_part2 () =
  Alcotest.(check string) "day03 part2" "TODO" (Day03.part2 example)

let suite =
  ( "day03",
    [
      Alcotest.test_case "part1 example" `Quick test_part1;
      Alcotest.test_case "part2 example" `Quick test_part2;
    ] )
