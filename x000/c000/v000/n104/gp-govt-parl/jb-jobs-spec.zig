const reqs = @import("rq-reqs-make.zig"); pub const name = "gp-govt-parl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.openparliament.ca" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accept", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/bills/?format=json&limit=1", .say = "up" }, .{ .name = "bill", .meth = .get, .urlz = "https://{{c.host}}/bills/?format=json&limit=20", .pick = "objects" }, .{ .name = "vote", .meth = .get, .urlz = "https://{{c.host}}/votes/?format=json&limit=20", .pick = "objects" } };
