open Aoc

let test_lines () =
  Alcotest.(check (list string))
    "preserves leading spaces" [ "  a"; "b" ] (Input.lines "  a\nb\n");
  Alcotest.(check (list string)) "empty" [] (Input.lines "")

let test_blocks () =
  Alcotest.(check (list string))
    "splits paragraphs" [ "a\nb"; "c" ]
    (Input.blocks "a\nb\n\nc\n")

let test_ints () =
  Alcotest.(check (list int))
    "extracts signed ints" [ 12; -34; 0; 5 ]
    (Input.ints "x=12, y=-34 -> 0 and +5")

let test_grid () =
  let g = Input.grid ".#\n#.\n" in
  Alcotest.(check (pair int int)) "dims" (2, 2) (Input.grid_dims g);
  Alcotest.(check bool) "in bounds" true (Input.in_bounds g 1 1);
  Alcotest.(check bool) "out of bounds" false (Input.in_bounds g 2 0)

let input_suite =
  ( "input",
    [
      Alcotest.test_case "lines" `Quick test_lines;
      Alcotest.test_case "blocks" `Quick test_blocks;
      Alcotest.test_case "ints" `Quick test_ints;
      Alcotest.test_case "grid" `Quick test_grid;
    ] )

let () =
  Alcotest.run "aoc2026"
    [
      input_suite;
      Test_day00.suite;
      Test_day01.suite;
      Test_day02.suite;
      Test_day03.suite (* NEW_TEST_MARKER *);
    ]
