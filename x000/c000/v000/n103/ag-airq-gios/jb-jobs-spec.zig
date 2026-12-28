const reqs = @import("rq-reqs-make.zig"); pub const name = "ag-airq-gios"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.gios.gov.pl" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/pjp-api/v1/rest/station/findAll?size=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/pjp-api/v1/rest/station/findAll" }, .{ .name = "indx", .meth = .get, .help = "station", .argn = 1, .urlz = "https://{{c.host}}/pjp-api/v1/rest/aqindex/getIndex/{{1}}" } };
