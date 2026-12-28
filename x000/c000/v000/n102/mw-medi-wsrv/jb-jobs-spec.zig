const reqs = @import("rq-reqs-make.zig"); pub const name = "mw-medi-wsrv"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://wsrv.nl/?url=wsrv.nl/lichtenstein.jpg&w=10", .say = "up" }, .{ .name = "thum", .meth = .get, .help = "link size out.", .argn = 3, .urlz = "https://wsrv.nl/?url={{1}}&w={{2}}", .save = 3 }, .{ .name = "info", .meth = .get, .help = "link", .argn = 1, .urlz = "https://wsrv.nl/?url={{1}}&output=json" } };
