const std = @import("std");

var stdout_mutex = std.Thread.Mutex {};

pub fn print(comptime fmt: []const u8, args: anytype) void {
    var buffer: [64]u8 = undefined;
    var stdout = std.fs.File.stdout();

    stdout_mutex.lock();
    defer stdout_mutex.unlock();

    var writer = stdout.writer(&buffer);
    var io = &writer.interface;

    io.print(fmt, args) catch return;
    io.flush() catch return;
}

