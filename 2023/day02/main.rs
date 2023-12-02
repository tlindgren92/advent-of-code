use std::fs;

fn main() {
    let input = fs::read_to_string("input.txt").expect("missing input.txt");
    let mut sum = 0;
    for line in input.lines() {
        let (game, rest) = line.split_once(':').unwrap();
        let id: u32 = game.trim_start_matches("Game ").parse().unwrap();
        if possible(rest) {
            sum += id;
        }
    }
    println!("{}", sum);
}

fn possible(rounds: &str) -> bool {
    for round in rounds.split(';') {
        for cube in round.split(',') {
            let cube = cube.trim();
            let (n, color) = cube.split_once(' ').unwrap();
            let n: u32 = n.parse().unwrap();
            let limit = match color {
                "red" => 12,
                "green" => 13,
                "blue" => 14,
                _ => unreachable!(),
            };
            if n > limit {
                return false;
            }
        }
    }
    true
}
