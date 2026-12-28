const reqs = @import("rq-reqs-make.zig"); pub const name = "ap-anml-phyl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.phylopic.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "auto", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/autocomplete?query={{1}}", .pick = "matches[]" }, .{ .name = "getz", .meth = .get, .help = "uuid", .argn = 1, .urlz = "https://{{c.host}}/images/{{1}}" } };
