const std = @import("std");

const Forest = enum {
    grass,
    tree,
};

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();
    const file = try cwd.openFile(init.io, "day3/input.txt", .{});
    defer file.close(init.io);

    var buf: [256]u8 = undefined;
    var file_reader = file.reader(init.io, &buf);
    const reader = &file_reader.interface;

    var map: std.ArrayList(std.ArrayList(Forest)) = .empty;
    while (try reader.takeDelimiter('\n')) |line| {
        var row: std.ArrayList(Forest) = .empty;

        for (line) |ch| {
            if (ch == '#') {
                try row.append(init.gpa, .tree);
            } else {
                try row.append(init.gpa, .grass);
            }
        }

        try map.append(init.gpa, row);
    }

    var count: usize = 0;
    const height = map.items.len;
    const width = map.items[0].items.len;
    std.debug.print("Width: {}, Height: {}\n", .{ width, height });

    for (0..width) |i| {
        for (0..height) |j| {
            // std.debug.print("i: {}, j: {}, ty: {s}\n", .{ i, j, @tagName(map.items[i].items[j]) });
            if (map.items[i].items[j] == .tree) {
                // scan row for another tree(top right)
                for (j + 1..width) |rj| {
                    if (map.items[i].items[rj] == .grass) {
                        continue;
                    }

                    const distance = rj - j;

                    // check bottom right
                    if (i + distance >= height or map.items[i + distance].items[rj] == .grass) {
                        continue;
                    }

                    // check bottom left
                    if (map.items[i + distance].items[j] == .grass) {
                        continue;
                    }

                    count += 1;
                }
            }
        }
    }

    for (map.items) |*row| {
        row.deinit(init.gpa);
    }
    map.deinit(init.gpa);

    std.debug.print("Count: {}\n", .{count});
}
