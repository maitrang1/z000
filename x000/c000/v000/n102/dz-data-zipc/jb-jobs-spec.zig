const reqs = @import("rq-reqs-make.zig"); pub const name = "dz-data-zipc"; pub const hint = " - put the Zipcodebase API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.zipcodebase.com/api/v1/status", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "code ctry", .argn = 2, .urlz = "https://app.zipcodebase.com/api/v1/search?codes={{1}}&country={{2}}" } };
