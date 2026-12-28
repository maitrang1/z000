const reqs = @import("rq-reqs-make.zig"); pub const name = "as-airq-smar"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.smartcitizen.me" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v0/devices?per_page=1", .say = "up" }, .{ .name = "devi", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v0/devices/{{1}}" }, .{ .name = "near", .meth = .get, .help = "lati long", .argn = 2, .urlz = "https://{{c.host}}/v0/devices?near={{1}},{{2}}&per_page=10" } };
