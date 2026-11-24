// sample test problem

use std::fs;

pub fn prob00_1() -> anyhow::Result<usize> {
    let content = fs::read_to_string("input/prob00.txt")?;

    let count = content
        .lines()
        .map(str::trim)
        .filter(|w| !w.is_empty() && !w.ends_with('s'))
        .count();

    Ok(count)
}

pub fn prob00_2() -> anyhow::Result<usize> {
    let content = fs::read_to_string("input/prob00.txt")?;

    let count = content
        .lines()
        .map(str::trim)
        .filter(|w| !w.is_empty())
        .filter(|&w| match w {
            "christmas" => true,
            "snowmen" => false,
            _ => !w.ends_with('s'),
        })
        .count();

    Ok(count)
}
