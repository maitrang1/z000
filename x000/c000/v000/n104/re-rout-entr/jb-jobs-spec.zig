const reqs = @import("rq-reqs-make.zig"); pub const name = "re-rout-entr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.entur.io" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "ET-Client-Name", "z000-cli" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stop", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/geocoder/v1/autocomplete?text={{1}}", .pick = "features[].properties.id" }, .{ .name = "trip", .meth = .post, .help = "from to", .argn = 2, .urlz = "https://{{c.host}}/journey-planner/v3/graphql", .body = "{\"query\":\"{trip(from:{place:\\\"{{1}}\\\"},to:{place:\\\"{{2}}\\\"}){tripPatterns{startTime duration}}}\"}", .kind = .json } };
