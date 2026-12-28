const reqs = @import("rq-reqs-make.zig"); pub const name = "eo-econ-onsz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.beta.ons.gov.uk" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/datasets?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/datasets?limit=20", .pick = "items[].id" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/datasets/{{1}}" } };
