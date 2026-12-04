const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();
    const file = try cwd.openFile(init.io, "day1/input.txt", .{});
    defer file.close(init.io);

    var buf: [256]u8 = undefined;
    var file_reader = file.reader(init.io, &buf);
    const reader = &file_reader.interface;

    var map: std.AutoHashMap(u32, u32) = .init(init.gpa);
    defer map.deinit();

    while (try reader.takeDelimiter('\n')) |line| {
        std.debug.print("{s}\n", .{line});
        var split = std.mem.splitScalar(u8, line, ' ');
        const first_str = split.next().?;

        const first = try std.fmt.parseInt(u32, first_str, 10);
        const value = try map.getOrPut(first);
        if (value.found_existing) {
            value.value_ptr.* += 1;
        } else {
            value.value_ptr.* = 1;
        }
    }

    const Entry = std.AutoHashMap(u32, u32).Entry;
    var top: [3]?Entry = .{ null, null, null };
    var iter = map.iterator();
    while (iter.next()) |row| {
        var curr: ?Entry = row;
        for (&top) |*slot| {
            if (slot.* == null or curr.?.value_ptr.* > slot.*.?.value_ptr.*) {
                const tmp = slot.*;
                slot.* = curr;
                curr = tmp;
                if (curr == null) {
                    break;
                }
            }
        }
    }

    std.debug.print("Top 3: {}, {}, {}, Result: {}\n", .{
        top[0].?.key_ptr.*,
        top[1].?.key_ptr.*,
        top[2].?.key_ptr.*,
        top[0].?.key_ptr.* * top[1].?.key_ptr.* * top[2].?.key_ptr.*,
    });
}
