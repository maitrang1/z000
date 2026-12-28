const reqs = @import("rq-reqs-make.zig"); pub const name = "db-data-borg"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "repo", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "borg\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "borg\nlist\n{{c.repo}}", .kind = .text }, .{ .name = "send", .meth = .exec, .help = "name path", .argn = 2, .body = "borg\ncreate\n{{c.repo}}::{{1}}\n{{2}}", .kind = .text, .say = "stored", .live = true }, .{ .name = "getz", .meth = .exec, .help = "name", .argn = 1, .body = "borg\nlist\n{{c.repo}}::{{1}}", .kind = .text } };
