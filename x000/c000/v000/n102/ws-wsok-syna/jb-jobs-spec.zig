const reqs = @import("rq-reqs-make.zig"); pub const name = "ws-wsok-syna"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "nats\nrtt", .kind = .text }, .{ .name = "send", .meth = .exec, .help = "subj text", .argn = 2, .body = "nats\npub\n{{1}}\n{{2}}", .kind = .text, .say = "sent", .live = true }, .{ .name = "list", .meth = .exec, .body = "nats\nstream\nls", .kind = .text } };
