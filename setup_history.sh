#!/usr/bin/env bash
set -euo pipefail

AUTHOR_NAME="${1:?Usage: setup_history.sh <name> <email>}"
AUTHOR_EMAIL="${2:?Usage: setup_history.sh <name> <email>}"

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_DIR"

# wipe any previous state
rm -rf .git 2023 README.md .gitignore

git init
git checkout -b main

commit_at() {
    local date="$1"
    shift
    GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" \
        git -c user.name="$AUTHOR_NAME" -c user.email="$AUTHOR_EMAIL" \
        commit "$@"
}

# ──────────────────────────────────────────────
# Commit 1: readme + day 1
# ──────────────────────────────────────────────

cat > README.md << 'README'
# advent of code

advent of code in rust.
README

cat > .gitignore << 'GI'
target/
Cargo.lock
*.swp
.DS_Store
GI

mkdir -p 2023/day01
cat > 2023/day01/main.rs << 'RS'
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
RS

cat > 2023/day01/input.txt << 'INPUT'
1abc2
pqr3stu8vwx
a1b2c3d4e5f
treb7uchet
INPUT

git add -A
commit_at "2023-12-01T22:14:00+01:00" -m "day 1 part 1"

# ──────────────────────────────────────────────
# Commit 2: day 2
# ──────────────────────────────────────────────

mkdir -p 2023/day02
cat > 2023/day02/main.rs << 'RS'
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
RS

cat > 2023/day02/input.txt << 'INPUT'
Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
INPUT

git add -A
commit_at "2023-12-02T20:40:00+01:00" -m "day 2"

# ──────────────────────────────────────────────
# Commit 3: day 3
# ──────────────────────────────────────────────

mkdir -p 2023/day03
cat > 2023/day03/main.rs << 'RS'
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
RS

cat > 2023/day03/input.txt << 'INPUT'
467..114..
...*......
..35..633.
......#...
617*......
.....+.58.
..592.....
......755.
...$.*....
.664.598..
INPUT

git add -A
commit_at "2023-12-03T23:05:00+01:00" -m "day 3 part 1, brute force grid scan"

# ──────────────────────────────────────────────
# Commit 4: day 4
# ──────────────────────────────────────────────

mkdir -p 2023/day04
cat > 2023/day04/main.rs << 'RS'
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
RS

cat > 2023/day04/input.txt << 'INPUT'
Card 1: 41 48 83 86 17 | 83 86  6 31 17  9 48 53
Card 2: 13 32 20 16 61 | 61 30 68 82 17 32 24 19
INPUT

git add -A
commit_at "2023-12-04T21:55:00+01:00" -m "day 4"

# ──────────────────────────────────────────────
# Commit 5: update readme with progress
# ──────────────────────────────────────────────

cat > README.md << 'README'
# advent of code

advent of code in rust.

## 2023

- [x] day 01
- [x] day 02
- [x] day 03 (part 1 only)
- [x] day 04

each day is a standalone `main.rs` that reads `input.txt` from its own dir.

```
cd 2023/day01
rustc main.rs && ./main
```
README

git add -A
commit_at "2024-01-07T17:20:00+01:00" -m "update readme with progress"
