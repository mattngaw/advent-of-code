let read_file (path : string) : string =
  In_channel.with_open_text path In_channel.input_all

let normalize_newlines (s : string) : string =
  let buf = Buffer.create (String.length s) in
  String.iter (fun c -> if c <> '\r' then Buffer.add_char buf c) s;
  Buffer.contents buf

let strip_trailing_newline (s : string) : string =
  let len = String.length s in
  if len > 0 && s.[len - 1] = '\n' then String.sub s 0 (len - 1) else s

let lines (s : string) : string list =
  let s = s |> normalize_newlines |> strip_trailing_newline in
  if String.length s = 0 then [] else String.split_on_char '\n' s

let non_empty_lines (s : string) : string list =
  lines s |> List.filter (fun l -> String.length l > 0)

let blocks (s : string) : string list =
  let s = s |> normalize_newlines |> strip_trailing_newline in
  let len = String.length s in
  if len = 0 then []
  else
    let rec loop start i acc =
      if i >= len then List.rev (String.sub s start (len - start) :: acc)
      else if i + 1 < len && s.[i] = '\n' && s.[i + 1] = '\n' then
        let chunk = String.sub s start (i - start) in
        let rec skip_blank j =
          if j < len && s.[j] = '\n' then skip_blank (j + 1) else j
        in
        let next = skip_blank (i + 2) in
        if next >= len then List.rev (chunk :: acc)
        else loop next next (chunk :: acc)
      else loop start (i + 1) acc
    in
    loop 0 0 []

let is_digit = function
  | '0' .. '9' -> true
  | _ -> false

let ints (s : string) : int list =
  let len = String.length s in
  let rec read_digits i acc =
    if i < len && is_digit s.[i] then
      read_digits (i + 1) ((acc * 10) + (Char.code s.[i] - Char.code '0'))
    else (acc, i)
  in
  let rec scan i acc =
    if i >= len then List.rev acc
    else if s.[i] = '-' && i + 1 < len && is_digit s.[i + 1] then
      let n, next = read_digits (i + 1) 0 in
      scan next (-n :: acc)
    else if is_digit s.[i] then
      let n, next = read_digits i 0 in
      scan next (n :: acc)
    else scan (i + 1) acc
  in
  scan 0 []

let grid (s : string) : char array array =
  lines s
  |> List.map (fun row -> Array.init (String.length row) (String.get row))
  |> Array.of_list

let grid_dims (g : 'a array array) : int * int =
  let rows = Array.length g in
  let cols = if rows = 0 then 0 else Array.length g.(0) in
  (rows, cols)

let in_bounds (g : 'a array array) (r : int) (c : int) : bool =
  r >= 0 && r < Array.length g && c >= 0 && c < Array.length g.(r)
