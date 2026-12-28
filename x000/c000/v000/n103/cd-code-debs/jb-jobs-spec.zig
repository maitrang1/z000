const reqs = @import("rq-reqs-make.zig"); pub const name = "cd-code-debs"; pub const hint = " - put a Debian Code Search API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "codesearch.debian.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-dcs-apikey", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/search?query=zig_version&match_mode=literal", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/api/v1/search?query={{1}}&match_mode=literal", .pick = "[].path" } };
