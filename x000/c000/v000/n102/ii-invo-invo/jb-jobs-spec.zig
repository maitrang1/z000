const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-invo-invo"; pub const hint = " - put the Invoice-Generator API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://invoice-generator.com/", .say = "up" }, .{ .name = "emit", .meth = .post, .help = "json out.", .argn = 2, .urlz = "https://invoice-generator.com", .body = "{{j1}}", .kind = .json, .save = 2 } };
