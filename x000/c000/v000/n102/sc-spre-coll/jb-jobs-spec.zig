const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-spre-coll"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "localhost:9980" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/hosting/capabilities", .say = "up" }, .{ .name = "disc", .meth = .get, .urlz = "https://{{c.host}}/hosting/discovery" }, .{ .name = "conv", .meth = .post, .help = "path kind out.", .argn = 3, .urlz = "https://{{c.host}}/cool/convert-to/{{2}}", .body = "1", .kind = .file, .save = 3 } };
