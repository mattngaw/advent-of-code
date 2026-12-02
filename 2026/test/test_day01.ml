open Aoc

let example =
  String.concat "\n" [ "1"; "2"; "1"; "2"; "1"; "1"; "2"; "3"; "4"; "3" ]

let test_part1 () =
  Alcotest.(check string) "day01 part1" "6" (Day01.part1 example)

let test_part2 () =
  Alcotest.(check string) "day01 part2" "24" (Day01.part2 example)

let suite =
  ( "day01",
    [
      Alcotest.test_case "part1 example" `Quick test_part1;
      Alcotest.test_case "part2 example" `Quick test_part2;
    ] )
