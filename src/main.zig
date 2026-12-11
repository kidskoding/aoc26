const std = @import("std");
const prob00 = @import("prob00.zig");
const prob01 = @import("prob01.zig");
const prob02 = @import("prob02.zig");

pub fn main(init: std.process.Init) !void {
    var buffer: [1024]u8 = undefined;
    var file_writer: std.Io.File.Writer = .init(.stdout(), init.io, &buffer);
    const out = &file_writer.interface;

    try out.print("problem 0 part 1: {d}\n", .{try prob00.part1(init.io, init.gpa)});
    try out.print("problem 0 part 2: {d}\n\n", .{try prob00.part2(init.io, init.gpa)});

    try out.print("problem 1 part 1: {d}\n", .{try prob01.part1(init.io, init.gpa)});
    try out.print("problem 1 part 2: {d}\n\n", .{try prob01.part2(init.io, init.gpa)});

    try out.print("problem 2 part 1: {d}\n", .{try prob02.part1(init.io, init.gpa)});
    try out.print("problem 2 part 2: {d}\n\n", .{try prob02.part2(init.io, init.gpa)});

    try out.flush();
}
