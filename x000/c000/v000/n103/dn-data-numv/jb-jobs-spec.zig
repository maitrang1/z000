const reqs = @import("rq-reqs-make.zig"); pub const name = "dn-data-numv"; pub const hint = " - put a numverify access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "apilayer.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/countries?access_key={{k}}", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "phone", .argn = 1, .urlz = "https://{{c.host}}/api/validate?access_key={{k}}&number={{1}}" } };
