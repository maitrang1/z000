const reqs = @import("rq-reqs-make.zig"); pub const name = "kn-keys-npoi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.npoint.io" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/{{1}}" }, .{ .name = "putz", .meth = .post, .help = "iden json", .argn = 2, .urlz = "https://{{c.host}}/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
