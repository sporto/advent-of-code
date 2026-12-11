import unicode.Graphemes

Col := [R, O, Y, G, B, V]

sequence = [R, O, Y, G, B, V]

Day02 :: {}.{
	part1 = |input| {
		_instructions = parse_input(input)?

		Ok("123")
	}
	part2 = |input| {
		_instructions = parse_input(input)?

		Ok("")
	}
	parse_input = |input| {
		input
			|> Str.trim_end
			|> Str.to_utf8
			|> List.map(|b| Str.from_utf8([b]) ?? "")
			|> List.map_try(char_to_col)
	}
	char_to_col = |char| {
		match char {
			"r" => Ok(R)
			"o" => Ok(O)
			"y" => Ok(Y)
			"g" => Ok(G)
			"b" => Ok(B)
			"v" => Ok(V)
			_ => Err(char)
		}
	}
	tap_debug = |val| {
		dbg val
		val
	}
}
