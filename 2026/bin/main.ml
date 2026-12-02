open Aoc

type part_filter = Both | Part1 | Part2

type config = {
  day : int option;
  run_all : bool;
  list_days : bool;
  example : bool;
  part : part_filter;
  input_path : string option;
}

let usage () =
  prerr_endline
    "Usage:\n\
    \  aoc <day> [--example] [--part 1|2] [--input PATH]\n\
    \  aoc --all [--example]\n\
    \  aoc --list"

let parse_args (argv : string array) : config =
  let cfg =
    ref
      {
        day = None;
        run_all = false;
        list_days = false;
        example = false;
        part = Both;
        input_path = None;
      }
  in
  let i = ref 1 in
  while !i < Array.length argv do
    match argv.(!i) with
    | "--all" | "-a" ->
        cfg := { !cfg with run_all = true };
        incr i
    | "--list" | "-l" ->
        cfg := { !cfg with list_days = true };
        incr i
    | "--example" | "-e" ->
        cfg := { !cfg with example = true };
        incr i
    | "--part" | "-p" -> (
        incr i;
        if !i >= Array.length argv then (
          usage ();
          exit 2);
        match argv.(!i) with
        | "1" ->
            cfg := { !cfg with part = Part1 };
            incr i
        | "2" ->
            cfg := { !cfg with part = Part2 };
            incr i
        | other ->
            Printf.eprintf "Invalid --part value: %s (expected 1 or 2)\n" other;
            exit 2)
    | "--input" | "-i" ->
        incr i;
        if !i >= Array.length argv then (
          usage ();
          exit 2);
        cfg := { !cfg with input_path = Some argv.(!i) };
        incr i
    | "--help" | "-h" ->
        usage ();
        exit 0
    | arg -> (
        match int_of_string_opt arg with
        | Some d when !cfg.day = None ->
            cfg := { !cfg with day = Some d };
            incr i
        | _ ->
            Printf.eprintf "Unexpected argument: %s\n" arg;
            usage ();
            exit 2)
  done;
  !cfg

let format_duration (seconds : float) : string =
  if seconds < 1e-3 then Printf.sprintf "%.1f µs" (seconds *. 1e6)
  else if seconds < 1.0 then Printf.sprintf "%.2f ms" (seconds *. 1e3)
  else Printf.sprintf "%.3f s" seconds

let timed (f : unit -> 'a) : 'a * float =
  let t0 = Unix.gettimeofday () in
  let res = f () in
  let t1 = Unix.gettimeofday () in
  (res, t1 -. t0)

let default_input_path ~(day : int) ~(example : bool) : string =
  let kind = if example then "example.txt" else "main.txt" in
  Printf.sprintf "inputs/day%02d/%s" day kind

let run_day (module D : Day.S) ~(example : bool) ~(part : part_filter)
    ~(input_path : string option) : float =
  let path =
    match input_path with
    | Some p -> p
    | None -> default_input_path ~day:D.day ~example
  in
  if not (Sys.file_exists path) then (
    Printf.eprintf "Missing input file: %s\n" path;
    if not example then
      Printf.eprintf "Tip: run `make fetch DAY=%d` or create %s\n" D.day path;
    exit 1);
  let input = Input.read_file path in
  let label = if example then "example" else "main" in
  Printf.printf "=== Day %02d (%s) ===\n" D.day label;
  let total = ref 0.0 in
  let run_part n f =
    let ans, dt = timed (fun () -> f input) in
    total := !total +. dt;
    Printf.printf "  Part %d: %-24s (%s)\n" n ans (format_duration dt)
  in
  (match part with
  | Both ->
      run_part 1 D.part1;
      run_part 2 D.part2
  | Part1 -> run_part 1 D.part1
  | Part2 -> run_part 2 D.part2);
  !total

let () =
  let cfg = parse_args Sys.argv in
  if cfg.list_days then
    List.iter
      (fun (module D : Day.S) -> Printf.printf "day%02d\n" D.day)
      Registry.all
  else if cfg.run_all then
    let days = List.filter (fun (module D : Day.S) -> D.day > 0) Registry.all in
    if days = [] then
      print_endline
        "No 2026 days registered yet. Run `make new DAY=1` to scaffold Day 1."
    else
      let total =
        List.fold_left
          (fun acc d ->
            acc
            +. run_day d ~example:cfg.example ~part:cfg.part ~input_path:None)
          0.0 days
      in
      Printf.printf "Total: %s\n" (format_duration total)
  else
    match cfg.day with
    | None ->
        usage ();
        exit 2
    | Some day -> (
        match Registry.find day with
        | None ->
            Printf.eprintf
              "Day %02d is not registered. Run `make new DAY=%d` to scaffold it.\n"
              day day;
            exit 1
        | Some d ->
            ignore
              (run_day d ~example:cfg.example ~part:cfg.part
                 ~input_path:cfg.input_path))
