const reqs = @import("rq-reqs-make.zig"); pub const name = "ad-anim-danb"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://safebooru.donmai.us/counts/posts.json", .say = "up" }, .{ .name = "tags", .meth = .get, .help = "word", .argn = 1, .urlz = "https://safebooru.donmai.us/tags.json?search[name_matches]={{1}}*&limit=20" } };
