const reqs = @import("rq-reqs-make.zig"); pub const name = "dw-dict-wikt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "en.wiktionary.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/w/api.php?action=query&meta=siteinfo&format=json", .say = "up" }, .{ .name = "defi", .meth = .get, .help = "word", .argn = 1, .urlz = "https://{{c.host}}/api/rest_v1/page/definition/{{1}}", .pick = "en[].definitions[].definition" } };
