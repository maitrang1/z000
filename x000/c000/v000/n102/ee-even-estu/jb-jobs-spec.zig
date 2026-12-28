const reqs = @import("rq-reqs-make.zig"); pub const name = "ee-even-estu"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "flowctl\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "flowctl\ncatalog\nlist", .kind = .text }, .{ .name = "read", .meth = .exec, .help = "coll", .argn = 1, .body = "flowctl\ncollections\nread\n--collection\n{{1}}\n--uncommitted", .kind = .text } };
