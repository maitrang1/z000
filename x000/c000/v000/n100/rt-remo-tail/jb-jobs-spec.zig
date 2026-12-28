const reqs = @import("rq-reqs-make.zig"); pub const name = "rt-remo-tail"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "tailscale\nstatus", .kind = .text }, .{ .name = "addr", .meth = .exec, .body = "tailscale\nip", .kind = .text }, .{ .name = "ping", .meth = .exec, .body = "tailscale\nversion", .kind = .text }, .{ .name = "runz", .meth = .exec, .help = "host cmnd", .argn = 2, .body = "tailscale\nssh\n{{1}}\n{{2}}", .kind = .text, .live = true } };
