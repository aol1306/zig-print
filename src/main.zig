const std = @import("std");
const print = @import("zig_print").print;

pub fn main() !void {
    print("All your {s} are belong to us.\n", .{"codebase"});
}
