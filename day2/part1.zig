const std = @import("std");

const colors = "roygbv";

pub fn main(init: std.process.Init) !void {
    const input = try std.Io.Dir.cwd().readFileAlloc(init.io, "day2/input.txt", init.gpa, .unlimited);
    defer init.gpa.free(input);

    var pos: usize = 0;
    var total: usize = 0;

    for (input) |c| {
        const target = std.mem.indexOfScalar(u8, colors, c) orelse continue;
        const dist = (target + colors.len - pos) % colors.len;
        total += if (dist == 0) colors.len else dist;
        pos = target;
    }

    std.debug.print("{d}\n", .{total});
}
