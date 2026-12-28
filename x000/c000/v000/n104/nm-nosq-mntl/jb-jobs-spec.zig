const reqs = @import("rq-reqs-make.zig"); pub const name = "nm-nosq-mntl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mantledb.sh" }, .{ "bckt", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "getz", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v2/{{c.bckt}}/{{1}}" }, .{ .name = "put", .meth = .post, .help = "name json", .argn = 2, .urlz = "https://{{c.host}}/v2/{{c.bckt}}/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
