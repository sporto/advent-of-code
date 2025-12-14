import advent
import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/result.{try}
import gleam/set
import gleam/string
import utils

pub fn day() {
  advent.Day(
    day: 7,
    parse:,
    part_a:,
    expected_a: option.Some(1711),
    wrong_answers_a: [],
    part_b:,
    expected_b: option.None,
    wrong_answers_b: [],
  )
}

fn parse(content) {
  let assert Ok(parsed) = parse_result(content)
  parsed
}

type Input =
  List(List(String))

// utils.Matrix(String)

fn parse_result(content) -> Result(Input, Nil) {
  content
  |> string.split("\n")
  |> list.map(parse_line)
  // |> utils.make_matrix
  |> Ok
}

fn parse_line(line) {
  line
  |> string.to_graphemes
}

type Acc {
  Acc(beams: set.Set(Int), splits: Int)
}

fn part_a(input: Input) {
  let acc = walk_next(input, Acc(set.new(), 0))
  acc.splits
}

fn walk_next(rows, acc: Acc) {
  case rows {
    [first, ..rest] -> walk(first, rest, acc)
    _ -> acc
  }
}

fn walk(first, rest, acc) {
  let next_acc =
    list.index_fold(first, acc, fn(acc, char, index) {
      case char {
        "S" -> {
          Acc(..acc, beams: set.insert(acc.beams, index))
        }
        "^" -> {
          let has_beam = set.contains(acc.beams, index)

          case has_beam {
            True -> {
              let next_splits = acc.splits + 1

              let next_beams =
                acc.beams
                |> set.delete(index)
                |> set.insert(index - 1)
                |> set.insert(index + 1)

              Acc(beams: next_beams, splits: next_splits)
            }
            False -> acc
          }
        }
        _ -> {
          acc
        }
      }
    })

  // echo next_acc.beams
  // echo next_acc.splits

  walk_next(rest, next_acc)
}

type Cache =
  dict.Dict(#(Int, Int), Int)

fn part_b(input) {
  let #(r, _) =
    b_fold_next_row(
      input,
      beam: option.None,
      cache: dict.new(),
      previous_row_index: -1,
    )
  r + 1
}

fn b_fold_next_row(
  rows,
  beam beam: option.Option(Int),
  cache cache: Cache,
  previous_row_index previous_row_index: Int,
) -> #(Int, Cache) {
  case rows {
    [first, ..rest] -> {
      let next_row_index = previous_row_index + 1

      b_fold_row(
        current: first,
        rest: rest,
        beam:,
        cache:,
        this_row_index: next_row_index,
      )
    }
    _ -> #(0, cache)
  }
}

fn b_fold_row(
  current current,
  rest rest,
  beam beam: option.Option(Int),
  cache cache: Cache,
  this_row_index this_row_index: Int,
) -> #(Int, Cache) {
  list.index_fold(current, #(0, cache), fn(acc, char, index) {
    let #(acc_n, acc_cache) = acc
    let coor = #(index, this_row_index)
    let #(r, next_cache) =
      b_fold_cell(rest, coor:, char:, cache: acc_cache, beam:)
    #(acc_n + r, next_cache)
  })
}

fn b_fold_cell(
  rest,
  beam beam: option.Option(Int),
  cache cache: Cache,
  char char: String,
  coor coor: #(Int, Int),
) -> #(Int, Cache) {
  let #(index, this_row_index) = coor

  case dict.get(cache, coor) {
    Ok(cached) -> #(cached, cache)
    Error(_) -> {
      case char {
        "S" -> {
          b_fold_next_row(
            rest,
            beam: option.Some(index),
            cache:,
            previous_row_index: this_row_index,
          )
        }
        "^" -> {
          case option.Some(index) == beam {
            True -> {
              let #(left, left_cache) =
                b_fold_next_row(
                  rest,
                  beam: option.Some(index - 1),
                  cache:,
                  previous_row_index: this_row_index,
                )

              let #(right, right_cache) =
                b_fold_next_row(
                  rest,
                  beam: option.Some(index + 1),
                  cache:,
                  previous_row_index: this_row_index,
                )

              let combined_cache =
                dict.combine(left_cache, right_cache, fn(one, other) {
                  int.max(one, other)
                })

              #(1 + left + right, combined_cache)
            }

            False -> #(0, cache)
          }
        }
        _ -> {
          case option.Some(index) == beam {
            True ->
              b_fold_next_row(
                rest,
                beam:,
                cache:,
                previous_row_index: this_row_index,
              )
            False -> #(0, cache)
          }
        }
      }
    }
  }
}
