const reqs = @import("rq-reqs-make.zig"); pub const name = "vs-virt-sdfz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "ssh\n-o\nBatchMode=yes\n{{c.user}}@sdf.org\nuptime", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "cmnd", .argn = 1, .body = "ssh\n-o\nBatchMode=yes\n{{c.user}}@sdf.org\n{{1}}", .kind = .text, .live = true } };
