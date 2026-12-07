const std = @import("std");

const key: []const u8 = "roygbv";

pub fn main(init: std.process.Init) !void {
    const str = try std.Io.Dir.cwd().readFileAlloc(init.io, "day2/input.txt", init.gpa, .unlimited);
    defer init.gpa.free(str);

    std.debug.print("{s}\n", .{str});

    var count: usize = 0;
    var i: u32 = 0;
    while (i < str.len - 1) {
        const cmp = if (i == 0 and str[i] == 'r') key[1..] else key;

        std.debug.print("curr: {c}\n", .{str[i]});
        var idx = std.mem.indexOfScalar(u8, cmp, str[i]) orelse 6;
        std.debug.print("idx1: {d}\n", .{idx});
        count += idx;

        var remainder: usize = key.len - idx;

        i += 1;
        if (i == str.len - 1) {
            break;
        }

        std.debug.print("curr: {c}\n", .{str[i]});
        while (true) {
            if (std.mem.indexOfScalar(u8, key[idx..], str[i])) |k| {
                count += k;

                if (k == 0) {
                    break;
                }

                std.debug.print("idx2: {d}\n", .{k});
                i += 1;

                std.debug.print("remainder: {d}, k: {d}\n", .{ remainder, k });
                remainder -= k;
                idx += k;

                if (i == str.len - 1) {
                    break;
                }
            } else {
                break;
            }
        }

        if (i == str.len - 1) {
            break;
        }

        count += remainder;
    }

    std.debug.print("{d}\n", .{count});
}
