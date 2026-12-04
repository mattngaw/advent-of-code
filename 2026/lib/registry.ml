let all : (module Day.S) list =
  [
    (module Day00);
    (module Day01);
    (module Day02);
    (module Day03) (* NEW_DAY_MARKER *);
  ]

let find (day : int) : (module Day.S) option =
  List.find_opt (fun (module D : Day.S) -> D.day = day) all
