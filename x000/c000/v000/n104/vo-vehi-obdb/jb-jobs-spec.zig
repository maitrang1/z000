const reqs = @import("rq-reqs-make.zig"); pub const name = "vo-vehi-obdb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.github.com/orgs/OBDb", .say = "up" }, .{ .name = "sigs", .meth = .get, .help = "repo", .argn = 1, .urlz = "https://raw.githubusercontent.com/OBDb/{{1}}/main/signalsets/v3/default.json" } };
