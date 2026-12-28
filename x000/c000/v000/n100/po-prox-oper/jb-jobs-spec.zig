const reqs = @import("rq-reqs-make.zig"); pub const name = "po-prox-oper"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.ipify.org?format=json", .say = "up" }, .{ .name = "addr", .meth = .get, .urlz = "https://api.ipify.org?format=json", .pick = "ip" }, .{ .name = "emit", .meth = .emit, .body = "opera://settings/vpn\n", .kind = .text } };
