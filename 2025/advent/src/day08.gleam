import advent
import gleam/dict
import gleam/float
import gleam/int
import gleam/list
import gleam/option
import gleam/pair
import gleam/result.{try}
import gleam/set
import gleam/string
import pprint
import utils

pub fn day() {
  advent.Day(
    day: 8,
    parse:,
    part_a:,
    expected_a: option.None,
    wrong_answers_a: [],
    part_b:,
    expected_b: option.None,
    wrong_answers_b: [],
  )
}

pub type Coor {
  Coor(x: Int, y: Int, z: Int)
}

fn parse(content) {
  let assert Ok(parsed) = parse_result(content)
  parsed
}

fn parse_result(content) {
  content
  |> string.split("\n")
  |> list.try_map(parse_line)
}

fn parse_line(line) {
  case string.split(line, ",") {
    [x, y, z] -> {
      use x <- try(int.parse(x))
      use y <- try(int.parse(y))
      use z <- try(int.parse(z))
      Ok(Coor(x:, y:, z:))
    }
    _ -> Error(Nil)
  }
}

pub type CoorsWithDist {
  CoorsWithDist(a: Coor, b: Coor, distance: Float)
}

pub type Group {
  Group(last_coors: CoorsWithDist, rest_coors: List(CoorsWithDist))
}

fn part_a(input: List(Coor)) {
  // echo "parsed"
  let assert Ok(distances) = make_distance_map(input)

  let sorted: List(CoorsWithDist) =
    distances
    |> dict.to_list
    |> list.map(fn(tuple) {
      let #(coors, distance) = tuple
      let #(a, b) = coors
      CoorsWithDist(a:, b:, distance:)
    })
    |> list.sort(fn(a, b) { float.compare(a.distance, b.distance) })

  list.fold(sorted, [], fn(acc: List(Group), coors_with_dist: CoorsWithDist) {
    // let #(coors, distance) = pair
    // let #(a, b) = coors

    case acc {
      [first_group, ..rest_groups] -> {
        let last_coors_in_group: CoorsWithDist = first_group.last_coors

        let connects =
          last_coors_in_group.a == coors_with_dist.a
          || last_coors_in_group.a == coors_with_dist.b
          || last_coors_in_group.b == coors_with_dist.a
          || last_coors_in_group.b == coors_with_dist.b

        case connects {
          True -> {
            [
              Group(last_coors: coors_with_dist, rest_coors: [
                last_coors_in_group,
                ..first_group.rest_coors
              ]),
              ..rest_groups
            ]
          }
          False -> [Group(last_coors: coors_with_dist, rest_coors: []), ..acc]
        }
      }
      _ -> [Group(last_coors: coors_with_dist, rest_coors: [])]
    }
  })
  |> list.length
}

fn make_distance_map(input) {
  list.try_fold(input, dict.new(), fn(acc1, coor1) {
    list.try_fold(input, acc1, fn(acc2, coor2) {
      case coor1 == coor2 {
        True -> Ok(acc2)
        False -> {
          let key1 = #(coor1, coor2)
          let key2 = #(coor2, coor1)
          let has_1 = dict.has_key(acc2, key1)
          let has_2 = dict.has_key(acc2, key2)
          // let key = coor1.x + coor.y
          case has_1 || has_2 {
            True -> Ok(acc2)
            False -> {
              use distance <- try(get_distance(coor1, coor2))

              acc2
              |> dict.insert(#(coor1, coor2), distance)
              |> Ok
            }
          }
        }
      }
    })
  })
}

fn get_distance(p: Coor, q: Coor) {
  let x = { p.x - q.x } * { p.x - q.x }
  let y = { p.y - q.y } * { p.y - q.y }
  let z = { p.z - q.z } * { p.z - q.z }
  int.square_root(x + y + z)
}

fn part_b(input) {
  todo
}
