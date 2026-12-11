// sample test problem

const std = @import("std");

pub fn part1(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob00.txt", gpa, .unlimited);
    defer gpa.free(input);

    var count: i64 = 0;
    var words = std.mem.tokenizeAny(u8, input, " \t\r\n");
    while (words.next()) |word| {
        if (!std.mem.endsWith(u8, word, "s")) count += 1;
    }

    return count;
}

pub fn part2(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob00.txt", gpa, .unlimited);
    defer gpa.free(input);

    var count: i64 = 0;
    var words = std.mem.tokenizeAny(u8, input, " \t\r\n");
    while (words.next()) |word| {
        if (std.mem.eql(u8, word, "christmas")) {
            count += 1;
        } else if (std.mem.eql(u8, word, "snowmen")) {
            continue;
        } else if (!std.mem.endsWith(u8, word, "s")) {
            count += 1;
        }
    }

    return count;
}
