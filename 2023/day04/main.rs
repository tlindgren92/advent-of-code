use std::collections::HashSet;
use std::fs;

fn main() {
    let input = fs::read_to_string("input.txt").expect("missing input.txt");
    let mut total = 0u32;
    for line in input.lines() {
        let (_, rest) = line.split_once(':').unwrap();
        let (win, have) = rest.split_once('|').unwrap();
        let win: HashSet<u32> = win.split_whitespace().map(|n| n.parse().unwrap()).collect();
        let matches = have
            .split_whitespace()
            .filter(|n| win.contains(&n.parse().unwrap()))
            .count() as u32;
        if matches > 0 {
            total += 1 << (matches - 1);
        }
    }
    println!("{}", total);
}
