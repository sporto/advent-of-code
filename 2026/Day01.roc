Day01 :: {}.{
	part1 = |input| {
		nums = parse_input(input)?

		nums
			|> tally
			|> Dict.to_list
			|> List.sort_by(|(_, count)| count)
			|> List.take_last(3)
		# |> tap_debug
			|> List.map(|(num, _)| num)
			|> List.fold(1, |acc, n| acc * n)
			|> I32.to_str
			|> Ok
	}
	part2 = |input| {
    	nums = parse_input(input)?

    	nums
    		|> tally
    		|> Dict.to_list
    		|> List.sort_by(|(_, count)| count)
    		|> List.take_first(3)
    		|> List.map(|(num, _)| num)
    		|> List.fold(1, |acc, n| acc * n)
    		|> I32.to_str
    		|> Ok
	}
	parse_input = |input| {
		input
			|> Str.split_on("\n")
			|> List.keep_if(|l| l != "")
			|> List.map_try(|line|
				I32.from_str(line))
	}
	tap_debug = |val| {
		dbg val
		val
	}
	tally = |nums| {
		List.fold(
			nums,
			Dict.empty(),
			|acc, n| {
				Dict.update(
					acc,
					n,
					|val| {
						match val {
							Err(Missing) => Ok(1)
							Ok(value) => Ok(value + 1)
						}
					},
				)
			},
		)
	}
}
