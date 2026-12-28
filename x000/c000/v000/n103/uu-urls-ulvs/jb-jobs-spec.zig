const reqs = @import("rq-reqs-make.zig"); pub const name = "uu-urls-ulvs"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ulvis.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "shrt", .meth = .get, .help = "url", .argn = 1, .urlz = "https://{{c.host}}/API/write/get?url={{1}}&type=json", .pick = "data.url", .live = true } };
