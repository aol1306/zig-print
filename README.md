# print

A library to print to stdout.

Created to test Zig's dependency management.

## Usage

Run:

```bash
zig fetch --save git+https://github.com/aol1306/zig-print
```

Then add the dependency to your `build.zig`:

```zig
const zig_print = b.dependency("zig_print", .{});
exe.root_module.addImport("zig_print", zig_print.module("zig_print"));
```

Now you can use the module in `main.zig`:

```zig
const print = @import("zig_print").print;

pub fn main() !void {
    print("I'm printing\n", .{});
}
```
