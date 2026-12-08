app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "0.1.0",
}

import Day01

import cli.OsStr
import cli.Path
import cli.Stdout

run! = |args| {
	day = match args {
		[first, second, ..] if first == "--" => Ok(OsStr.display(second))
		[first, ..] => Ok(OsStr.display(first))
		[] => Err(MissingDay)
	}?

	example = Path.read_utf8!("inputs/${day}e.txt")?
	input = Path.read_utf8!("inputs/${day}.txt")?

	(part1e, part1, part2e, part2) = match day {
		"01" => (Day01.part1(example)?, Day01.part1(input)?, Day01.part2(example)?, Day01.part2(input)?)

		_ => ("Error", "Error", "Error", "Error")
	}

	_ = Stdout.line!("Part 1 ex: ${part1e}")
	_ = Stdout.line!("Part 1: ${part1}")
	_ = Stdout.line!("Part 2 ex: ${part2e}")
	_ = Stdout.line!("Part 2: ${part2}")
	Ok({})
}

main! = |args| run!(args)
