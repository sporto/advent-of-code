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
    expected_b: option.Some(36_706_966_158_365),
    wrong_answers_b: [3420],
  )
}

type Input =
  utils.Matrix(String)

fn parse(content) {
  content
  |> string.split("\n")
  |> list.filter_map(parse_line)
  |> utils.make_matrix
}

fn parse_line(line) {
  // Only keep lines where we have symbols
  let chars =
    line
    |> string.to_graphemes

  case list.all(chars, fn(char) { char == "." }) {
    True -> Error(Nil)
    False -> Ok(chars)
  }
}

// We want to know where is the beam coming from
// Each beam should have a history
// type Acc {
//   Acc(beams: dict.Dict(Int, Beam), splits: Int)
// }

fn part_a(input: Input) {
  todo
  // let acc = walk_next(input, Acc(dict.new(), splits: 0))
  // acc.splits
}

// fn walk_next(rows, acc: Acc) {
//   case rows {
//     [first, ..rest] -> walk(first, rest, acc)
//     _ -> acc
//   }
// }

// fn walk(first, rest, acc) {
//   let next_acc =
//     list.index_fold(first, acc, fn(acc, char, index) {
//       case char {
//         "S" -> {
//           Acc(
//             ..acc,
//             beams: dict.insert(acc.beams, index, Beam([])),
//             // acc_beams: acc.acc_beams + 1,
//           )
//         }
//         "^" -> {
//           let current_beam = dict.get(acc.beams, index)

//           case current_beam {
//             Ok(beam) -> {
//               let next_splits = acc.splits + 1

//               let beam_with_history = Beam(list.append(beam.history, [char]))

//               let next_beams =
//                 acc.beams
//                 |> dict.delete(index)
//                 |> dict.insert(index - 1, beam_with_history)
//                 |> dict.insert(index + 1, beam_with_history)

//               Acc(beams: next_beams, splits: next_splits)
//             }
//             Error(_) -> acc
//           }
//         }
//         _ -> {
//           acc
//         }
//       }
//     })

//   // echo next_acc.beams
//   // echo next_acc.splits

//   walk_next(rest, next_acc)
// }

fn part_b(matrix: Input) {
  let width = utils.matrix_width(matrix)
  // echo width

  let range = list.range(0, width)

  1
  + list.fold(range, 0, fn(acc, ix) {
    let #(this, _) = walk_down(#(ix, 0), False, matrix, dict.new())
    acc + this
  })
}

fn walk_down(coor, beam, matrix, cache) {
  case dict.get(cache, coor) {
    Ok(n) -> #(n, cache)
    Error(_) -> {
      // echo coor
      let #(x, y) = coor
      // echo dict.get(matrix, coor)
      case dict.get(matrix, coor) {
        Error(_) -> #(0, cache)
        Ok("S") -> walk_down(#(x, y + 1), True, matrix, cache)
        Ok("^") ->
          case beam {
            True -> {
              let #(l, lcache) = walk_down(#(x - 1, y + 1), True, matrix, cache)
              let #(r, rcache) =
                walk_down(#(x + 1, y + 1), True, matrix, lcache)

              let answer = 1 + l + r

              let next_cache =
                cache
                |> dict.insert(coor, answer)
                |> dict.combine(lcache, int.max)
                |> dict.combine(rcache, int.max)

              #(answer, next_cache)
            }
            False -> #(0, cache)
          }
        Ok(_) -> walk_down(#(x, y + 1), beam, matrix, cache)
      }
    }
  }
}
