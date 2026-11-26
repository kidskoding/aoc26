// sample test problem

pub fn prob00_1() -> anyhow::Result<usize> {
    let content = include_str!("input/prob00.txt");

    let count = content
        .lines()
        .map(str::trim)
        .filter(|w| !w.is_empty() && !w.ends_with('s'))
        .count();

    Ok(count)
}

pub fn prob00_2() -> anyhow::Result<usize> {
    let content = include_str!("input/prob00.txt");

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
