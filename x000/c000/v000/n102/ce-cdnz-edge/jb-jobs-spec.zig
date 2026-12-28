const reqs = @import("rq-reqs-make.zig"); pub const name = "ce-cdnz-edge"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "edgeone\n-v", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "edgeone\nwhoami", .kind = .text }, .{ .name = "pubz", .meth = .exec, .help = "path name", .argn = 2, .body = "edgeone\npages\ndeploy\n{{1}}\n-n\n{{2}}", .kind = .text, .live = true } };
