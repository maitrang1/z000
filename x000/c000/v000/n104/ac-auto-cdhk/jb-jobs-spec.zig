const reqs = @import("rq-reqs-make.zig"); pub const name = "ac-auto-cdhk"; pub const hint = " - put a codehooks.io API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "stge", "dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "getz", .meth = .get, .help = "coll", .argn = 1, .urlz = "https://{{c.host}}/{{c.stge}}/{{1}}" }, .{ .name = "add", .meth = .post, .help = "coll json", .argn = 2, .urlz = "https://{{c.host}}/{{c.stge}}/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
