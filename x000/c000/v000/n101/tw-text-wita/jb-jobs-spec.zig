const reqs = @import("rq-reqs-make.zig"); pub const name = "tw-text-wita"; pub const hint = " - put a Wit.ai server access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.wit.ai" }, .{ "voic", "wit$Rebecca" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" }, .{ "accept", "audio/mpeg3" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/voices?v=20240304", .say = "up" }, .{ .name = "make", .meth = .post, .help = "text outf", .argn = 2, .urlz = "https://{{c.host}}/synthesize?v=20240304", .body = "{\"q\":\"{{1}}\",\"voice\":\"{{c.voic}}\"}", .kind = .json, .save = 2 } };
