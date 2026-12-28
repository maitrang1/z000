const reqs = @import("rq-reqs-make.zig"); pub const name = "mh-mock-http"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://httpbin.org/get", .say = "up" }, .{ .name = "echo", .meth = .post, .help = "json", .argn = 1, .urlz = "https://httpbin.org/post", .body = "{{j1}}", .kind = .json, .pick = "json" }, .{ .name = "code", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://httpbin.org/status/{{1}}", .say = "ok" } };
