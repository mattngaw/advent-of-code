# Advent of Code 2026 (OCaml)

Single Dune workspace for 2026, using OCaml 5.5 + `Stdlib` + `alcotest`.

## Environment

A repo-local opam switch lives at `../_opam`. `make` invokes it automatically, or activate it in your shell:

```sh
eval "$(opam env --switch=..)"   # from 2026/
# or from repo root:
eval "$(opam env)"
```

## Daily workflow

```sh
make new DAY=1              # scaffold lib/days/day01.ml, test/test_day01.ml, inputs/day01/example.txt
make fetch DAY=1            # download inputs/day01/main.txt (cached, gitignored)
make test                   # run Alcotest suite
make run DAY=1 EXAMPLE=1    # run on inputs/day01/example.txt
make run DAY=1              # run on inputs/day01/main.txt (with timings)
make run DAY=1 PART=1       # run only part 1
make all                    # run all completed 2026 days
make fmt                    # format with ocamlformat
make utop                   # open REPL with Aoc library loaded
```

### Input fetching (`make fetch`)

Put your Advent of Code `session` cookie in one of:
- `AOC_SESSION` environment variable
- `../.aoc-session` (gitignored)
- `~/.config/aoc/session`

`2026/inputs/` is gitignored so personal puzzle inputs are never committed.
