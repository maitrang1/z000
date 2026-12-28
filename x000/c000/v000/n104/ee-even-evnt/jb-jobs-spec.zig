const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-even-evnt"; pub const hint = " - put \"username:password\" for the Eventfinda API in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.eventfinda.co.nz" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/events.json?rows=1", .say = "up" }, .{ .name = "srch", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/v2/events.json?rows=10&q={{1}}" }, .{ .name = "locn", .meth = .get, .urlz = "https://{{c.host}}/v2/locations.json?rows=20" } };
