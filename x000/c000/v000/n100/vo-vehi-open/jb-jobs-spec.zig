const reqs = @import("rq-reqs-make.zig"); pub const name = "vo-vehi-open"; pub const hint = " - put the Open Charge Map API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.openchargemap.io/v3/poi?maxresults=1", .say = "up" }, .{ .name = "near", .meth = .get, .help = "latt long", .argn = 2, .urlz = "https://api.openchargemap.io/v3/poi?latitude={{1}}&longitude={{2}}&distance=10&distanceunit=KM&maxresults=20&compact=true" } };
