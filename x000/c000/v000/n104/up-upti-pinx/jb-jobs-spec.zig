const reqs = @import("rq-reqs-make.zig"); pub const name = "up-upti-pinx"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://pingbreak.com/", .say = "up" }, .{ .name = "open", .meth = .emit, .body = "https://pingbreak.com/", .kind = .text } };
