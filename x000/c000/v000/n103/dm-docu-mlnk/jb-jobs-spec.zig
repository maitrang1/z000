const reqs = @import("rq-reqs-make.zig"); pub const name = "dm-docu-mlnk"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.microlink.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/?url=https%3A%2F%2Fexample.com", .say = "up" }, .{ .name = "meta", .meth = .get, .help = "url", .argn = 1, .urlz = "https://{{c.host}}/?url={{1}}", .pick = "data" } };
