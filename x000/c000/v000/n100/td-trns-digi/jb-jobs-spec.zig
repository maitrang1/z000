const reqs = @import("rq-reqs-make.zig"); pub const name = "td-trns-digi"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "rata.digitraffic.fi" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "accept-encoding", "gzip" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/metadata/train-categories", .say = "up" }, .{ .name = "trai", .meth = .get, .help = "number", .argn = 1, .urlz = "https://{{c.host}}/api/v1/trains/latest/{{1}}" }, .{ .name = "live", .meth = .get, .help = "station", .argn = 1, .urlz = "https://{{c.host}}/api/v1/live-trains/station/{{1}}" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/metadata/stations", .pick = "[].stationName" } };
