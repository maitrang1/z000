const reqs = @import("rq-reqs-make.zig"); pub const name = "tc-trns-ctaz"; pub const hint = " - put a CTA Train Tracker key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "lapi.transitchicago.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/1.0/ttarrivals.aspx?key={{k}}&mapid=40380&max=1&outputType=JSON", .say = "up" }, .{ .name = "trai", .meth = .get, .help = "station", .argn = 1, .urlz = "https://{{c.host}}/api/1.0/ttarrivals.aspx?key={{k}}&mapid={{1}}&outputType=JSON", .pick = "ctatt" } };
