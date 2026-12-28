const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-code-chrm"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "chromium.googlesource.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "find", .meth = .emit, .help = "text", .argn = 1, .body = "https://source.chromium.org/search?q={{1}}\n", .kind = .form }, .{ .name = "file", .meth = .get, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/chromium/src/+/main/{{1}}?format=TEXT" } };
