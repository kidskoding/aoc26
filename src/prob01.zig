const std = @import("std");

pub fn part1(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob01.txt", gpa, .unlimited);
    defer gpa.free(input);

    var freq: std.array_hash_map.Auto(i64, u32) = .empty;
    defer freq.deinit(gpa);

    var lines = std.mem.tokenizeAny(u8, input, "\r\n");
    while (lines.next()) |line| {
        const entry = try freq.getOrPutValue(gpa, try std.fmt.parseInt(i64, line, 10), 0);
        entry.value_ptr.* += 1;
    }

    var product: i64 = 1;
    for (0..@min(3, freq.count())) |_| {
        const i = std.mem.findMax(u32, freq.values());
        product *= freq.keys()[i];
        freq.swapRemoveAt(i);
    }

    return product;
}

pub fn part2(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob01.txt", gpa, .unlimited);
    defer gpa.free(input);

    var freq: std.array_hash_map.Auto(i64, u32) = .empty;
    defer freq.deinit(gpa);

    var lines = std.mem.tokenizeAny(u8, input, "\r\n");
    while (lines.next()) |line| {
        const entry = try freq.getOrPutValue(gpa, try std.fmt.parseInt(i64, line, 10), 0);
        entry.value_ptr.* += 1;
    }

    var product: i64 = 1;
    for (0..@min(3, freq.count())) |_| {
        const i = std.mem.findMin(u32, freq.values());
        product *= freq.keys()[i];
        freq.swapRemoveAt(i);
    }

    return product;
}
