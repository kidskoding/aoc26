const std = @import("std");

pub fn part1(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob02.txt", gpa, .unlimited);
    defer gpa.free(input);

    const seq = "roygbv";

    var prev: usize = 0;
    var total: i64 = 0;
    for (std.mem.trimEnd(u8, input, "\r\n")) |ch| {
        const cur = std.mem.findScalar(u8, seq, ch) orelse return error.InvalidInput;
        const val = (cur + seq.len - prev) % seq.len;
        total += if (val == 0) 6 else @intCast(val);
        prev = cur;
    }

    return total;
}

pub fn part2(_: std.Io, _: std.mem.Allocator) !i64 {
    return -1;
}
