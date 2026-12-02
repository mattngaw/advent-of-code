open Aoc

let example = "rrrvbgggg"

let test_part1 () =
  Alcotest.(check string) "day02 part1" "51" (Day02.part1 example)

let test_part2 () =
  Alcotest.(check string) "day02 part2" "51" (Day02.part2 example)

let suite =
  ( "day02",
    [
      Alcotest.test_case "part1 example" `Quick test_part1;
      Alcotest.test_case "part2 example" `Quick test_part2;
    ] )
