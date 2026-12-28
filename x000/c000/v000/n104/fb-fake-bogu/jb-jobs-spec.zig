const reqs = @import("rq-reqs-make.zig"); pub const name = "fb-fake-bogu"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "dotnet\n--version", .kind = .text }, .{ .name = "addz", .meth = .exec, .help = "fold", .argn = 1, .body = "dotnet\nadd\n{{1}}\npackage\nBogus", .kind = .text, .say = "added", .live = true } };
