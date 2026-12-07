const std = @import("std");

const colors = "roygbv";

inline fn distance(c: u8) usize {
    switch (c) {
        'r' => 6,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
    }
}

pub fn main(init: std.process.Init) !void {
    const input = try std.Io.Dir.cwd().readFileAlloc(init.io, "day2/input.txt", init.gpa, .unlimited);
    defer init.gpa.free(input);

    var map: std.AutoHashMap(u8, usize) = .init(init.gpa);
    defer map.deinit();

    for (input) |c| {
        const entry = try map.getOrPut(c);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var i: usize = 0;
    var new_input = try init.gpa.dupe(u8, input);
    defer init.gpa.free(new_input);

    for ([_]u8{ 'r', 'v', 'b', 'g', 'y', 'o' }) |c| {
        if (map.get(c)) |entry| {
            for (0..entry) |_| {
                new_input[i] = c;
                i += 1;
            }
        }
    }

    std.debug.print("new: {s}\n", .{new_input});

    var pos: usize = 0;
    var total: usize = 0;

    for (new_input) |c| {
        const target = std.mem.indexOfScalar(u8, colors, c) orelse continue;
        const dist = (target + colors.len - pos) % colors.len;
        total += if (dist == 0) colors.len else dist;
        pos = target;
    }

    std.debug.print("{d}\n", .{total});
}
