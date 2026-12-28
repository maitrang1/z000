const reqs = @import("rq-reqs-make.zig"); pub const name = "es-even-sess"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "sessionize.com" }, .{ "evnt", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/{{c.evnt}}/view/Sessions", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v2/{{c.evnt}}/view/Sessions" }, .{ .name = "spkr", .meth = .get, .urlz = "https://{{c.host}}/api/v2/{{c.evnt}}/view/Speakers", .pick = "[].fullName" } };
