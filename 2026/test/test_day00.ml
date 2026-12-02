open Aoc

let example = "10 -3 5\n20 4\n"

let test_part1 () =
  Alcotest.(check string) "day00 part1" "36" (Day00.part1 example)

let test_part2 () =
  Alcotest.(check string) "day00 part2" "2" (Day00.part2 example)

let suite =
  ( "day00",
    [
      Alcotest.test_case "part1 example" `Quick test_part1;
      Alcotest.test_case "part2 example" `Quick test_part2;
    ] )
