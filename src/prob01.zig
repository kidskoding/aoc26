const std = @import("std");

pub fn part1(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob01.txt", gpa, .unlimited);
    defer gpa.free(input);

    var freq: std.AutoArrayHashMapUnmanaged(i64, u32) = .empty;
    defer freq.deinit(gpa);
    var lines = std.mem.tokenizeScalar(u8, input, '\n');
    while (lines.next()) |line| {
        const entry = try freq.getOrPut(gpa, try std.fmt.parseInt(i64, line, 10));
        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    var product: i64 = 1;
    for (0..3) |_| {
        const counts = freq.values();
        if (counts.len == 0) break;
        const i = std.mem.findMax(u32, counts);
        product *= freq.keys()[i];
        freq.swapRemoveAt(i);
    }

    return product;
}

pub fn part2(io: std.Io, gpa: std.mem.Allocator) !i64 {
    const input = try std.Io.Dir.cwd().readFileAlloc(io, "input/prob01.txt", gpa, .unlimited);
    defer gpa.free(input);

    var freq: std.AutoArrayHashMapUnmanaged(i64, u32) = .empty;
    defer freq.deinit(gpa);
    var lines = std.mem.tokenizeScalar(u8, input, '\n');
    while (lines.next()) |line| {
        const entry = try freq.getOrPut(gpa, try std.fmt.parseInt(i64, line, 10));
        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    var product: i64 = 1;
    for (0..3) |_| {
        const counts = freq.values();
        if (counts.len == 0) break;
        const i = std.mem.findMin(u32, counts);
        product *= freq.keys()[i];
        freq.swapRemoveAt(i);
    }

    return product;
}
