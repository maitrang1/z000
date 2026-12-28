const reqs = @import("rq-reqs-make.zig"); pub const name = "po-phot-open"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.openverse.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/images/?q=cat&page_size=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v1/images/?q={{1}}&page_size=10", .pick = "results[].url" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/images/{{1}}/" } };
