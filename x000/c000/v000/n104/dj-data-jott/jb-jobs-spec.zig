const reqs = @import("rq-reqs-make.zig"); pub const name = "dj-data-jott"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "jotta-cli\nstatus", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "jotta-cli\nls", .kind = .text }, .{ .name = "save", .meth = .exec, .help = "path", .argn = 1, .body = "jotta-cli\narchive\n{{1}}", .kind = .text, .say = "stored", .live = true } };
