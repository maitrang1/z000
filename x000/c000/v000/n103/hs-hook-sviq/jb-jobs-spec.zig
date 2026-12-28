const reqs = @import("rq-reqs-make.zig"); pub const name = "hs-hook-sviq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.play.svix.com" }, .{ "toke", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .post, .help = "data-json", .argn = 1, .urlz = "https://{{c.host}}/api/v1/in/{{c.toke}}/", .body = "{{j1}}", .kind = .json, .live = true, .say = "sent" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/history/{{c.toke}}/" } };
