const reqs = @import("rq-reqs-make.zig"); pub const name = "dz-data-zero"; pub const hint = " - put the ZeroBounce API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.zerobounce.net/v2/getcredits?api_key={{k}}", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "mail", .argn = 1, .urlz = "https://api.zerobounce.net/v2/validate?api_key={{k}}&email={{1}}&ip_address=" } };
