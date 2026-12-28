const reqs = @import("rq-reqs-make.zig"); pub const name = "tml-text-mine-lang"; pub const hint = " - put a languagelayer access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.languagelayer.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/languages?access_key={{k}}", .say = "up" }, .{ .name = "dtct", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/detect?access_key={{k}}&query={{1}}", .pick = "results" } };
