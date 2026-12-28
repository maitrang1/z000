const reqs = @import("rq-reqs-make.zig"); pub const name = "sf-subd-free"; pub const hint = " - put the FreeDNS update token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://freedns.afraid.org/", .say = "up" }, .{ .name = "putz", .meth = .get, .urlz = "https://freedns.afraid.org/dynamic/update.php?{{k}}", .live = true }, .{ .name = "look", .meth = .exec, .help = "name", .argn = 1, .body = "host\n{{1}}", .kind = .text } };
