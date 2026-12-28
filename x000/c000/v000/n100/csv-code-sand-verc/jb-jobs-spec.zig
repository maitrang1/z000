const reqs = @import("rq-reqs-make.zig"); pub const name = "csv-code-sand-verc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "sandbox\n--version", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "sandbox\nlist", .kind = .text }, .{ .name = "make", .meth = .exec, .body = "sandbox\ncreate", .kind = .text, .live = true }, .{ .name = "runz", .meth = .exec, .help = "iden cmnd", .argn = 2, .body = "sandbox\nexec\n{{1}}\n--\nsh\n-c\n{{2}}", .kind = .text, .live = true } };
