const reqs = @import("rq-reqs-make.zig"); pub const name = "nr-nosq-rstd"; pub const hint = " - put a restdb.io API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "coll", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/rest/{{c.coll}}?max=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.hosn}}/rest/{{c.coll}}?max=20" }, .{ .name = "make", .meth = .post, .help = "doc-json", .argn = 1, .urlz = "https://{{c.hosn}}/rest/{{c.coll}}", .body = "{{j1}}", .kind = .json, .pick = "_id", .live = true } };
