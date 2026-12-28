const reqs = @import("rq-reqs-make.zig"); pub const name = "kl-keys-laye"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "port", "6379" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "redis-cli\n--tls\n-h\n{{c.host}}\n-p\n{{c.port}}\nPING", .kind = .text }, .{ .name = "getz", .meth = .exec, .help = "name", .argn = 1, .body = "redis-cli\n--tls\n-h\n{{c.host}}\n-p\n{{c.port}}\nGET\n{{1}}", .kind = .text }, .{ .name = "putz", .meth = .exec, .help = "name valu", .argn = 2, .body = "redis-cli\n--tls\n-h\n{{c.host}}\n-p\n{{c.port}}\nSET\n{{1}}\n{{2}}", .kind = .text, .live = true } };
