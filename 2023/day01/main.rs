use std::fs;

fn main() {
    let input = fs::read_to_string("input.txt").expect("missing input.txt");
    let total: u32 = input.lines().map(calibration).sum();
    println!("{}", total);
}

fn calibration(line: &str) -> u32 {
    let digits: Vec<u32> = line.chars().filter_map(|c| c.to_digit(10)).collect();
    if digits.is_empty() {
        return 0;
    }
    digits.first().unwrap() * 10 + digits.last().unwrap()
}
