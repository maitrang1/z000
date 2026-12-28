const reqs = @import("rq-reqs-make.zig"); pub const name = "di-disa-iris"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "service.iris.edu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/fdsnws/event/1/version", .say = "up" }, .{ .name = "quak", .meth = .get, .help = "min-magnitude", .argn = 1, .urlz = "https://{{c.host}}/fdsnws/event/1/query?format=text&limit=20&minmagnitude={{1}}" }, .{ .name = "stns", .meth = .get, .help = "network-code", .argn = 1, .urlz = "https://{{c.host}}/fdsnws/station/1/query?format=text&level=station&net={{1}}" } };
