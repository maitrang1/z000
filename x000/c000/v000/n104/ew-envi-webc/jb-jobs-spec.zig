const reqs = @import("rq-reqs-make.zig"); pub const name = "ew-envi-webc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.websitecarbon.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/data?bytes=1000&green=0", .say = "up" }, .{ .name = "data", .meth = .get, .help = "byts gren", .argn = 2, .urlz = "https://{{c.host}}/data?bytes={{1}}&green={{2}}" } };
