const reqs = @import("rq-reqs-make.zig"); pub const name = "mq-malw-qutt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "doma", .argn = 1, .body = "https://quttera.com/detailed_report/{{1}}\n", .kind = .text }, .{ .name = "scan", .meth = .emit, .body = "https://quttera.com/website-malware-scanner\n", .kind = .text } };
