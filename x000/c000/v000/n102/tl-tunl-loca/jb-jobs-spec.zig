const reqs = @import("rq-reqs-make.zig"); pub const name = "tl-tunl-loca"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://localtunnel.me/", .say = "up" }, .{ .name = "open", .meth = .exec, .help = "port", .argn = 1, .body = "lt\n--port\n{{1}}", .kind = .text, .live = true } };
