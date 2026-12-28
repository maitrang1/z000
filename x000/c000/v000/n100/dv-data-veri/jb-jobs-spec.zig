const reqs = @import("rq-reqs-make.zig"); pub const name = "dv-data-veri"; pub const hint = " - put a Veriphone API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.veriphone.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/credits?key={{k}}", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "phone", .argn = 1, .urlz = "https://{{c.host}}/v2/verify?phone={{1}}&key={{k}}" } };
