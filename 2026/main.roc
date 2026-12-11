app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "0.1.0",
}

import Day02 as Day

import cli.OsStr
import cli.Path
import cli.Stdout

Part := [P1, P2]

day : Str
day = "02"

part : Part
part = P1

run_part! = |part_to_run, content| {
	match part_to_run {
		P1 => Day.part1(content)
		P2 => Day.part2(content)
	}
}

run! = |_args| {
	content_ex = Path.read_utf8!("inputs/${day}e.txt")?
	content = Path.read_utf8!("inputs/${day}.txt")?

	result_ex = run_part!(part, content_ex)?
	result = run_part!(part, content)?

	_ = Stdout.line!("Ex: ${result_ex}")
	_ = Stdout.line!(result)

	Ok({})
}

main! = |args| run!(args)
