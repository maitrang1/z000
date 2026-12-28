const reqs = @import("rq-reqs-make.zig"); pub const name = "ep-educ-phet"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "phet.colorado.edu" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/services/metadata/1.3/simulations?format=json&locale=en&type=html", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/services/metadata/1.3/simulations?format=json&locale=en&type=html" } };
