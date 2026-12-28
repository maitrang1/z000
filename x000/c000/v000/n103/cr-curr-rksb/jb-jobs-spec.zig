const reqs = @import("rq-reqs-make.zig"); pub const name = "cr-curr-rksb"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.riksbank.se" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/swea/v1/Series/SEKEURPMI", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/swea/v1/Series", .pick = "[].seriesId" }, .{ .name = "rate", .meth = .get, .help = "series-id", .argn = 1, .urlz = "https://{{c.host}}/swea/v1/Observations/Latest/{{1}}", .pick = "value" } };
