use std::fs;

fn main() {
    let input = fs::read_to_string("input.txt").expect("missing input.txt");
    let grid: Vec<Vec<char>> = input.lines().map(|l| l.chars().collect()).collect();
    let rows = grid.len();
    let cols = grid[0].len();
    let mut total = 0u32;

    for r in 0..rows {
        let mut c = 0;
        while c < cols {
            if grid[r][c].is_ascii_digit() {
                let start = c;
                while c < cols && grid[r][c].is_ascii_digit() {
                    c += 1;
                }
                let num: u32 = grid[r][start..c].iter().collect::<String>().parse().unwrap();
                if has_symbol_adjacent(&grid, r, start, c - 1) {
                    total += num;
                }
            } else {
                c += 1;
            }
        }
    }
    println!("{}", total);
}

fn has_symbol_adjacent(grid: &[Vec<char>], row: usize, start: usize, end: usize) -> bool {
    let rows = grid.len() as i32;
    let cols = grid[0].len() as i32;
    for r in (row as i32 - 1)..=(row as i32 + 1) {
        for c in (start as i32 - 1)..=(end as i32 + 1) {
            if r < 0 || c < 0 || r >= rows || c >= cols {
                continue;
            }
            let ch = grid[r as usize][c as usize];
            if !ch.is_ascii_digit() && ch != '.' {
                return true;
            }
        }
    }
    false
}
