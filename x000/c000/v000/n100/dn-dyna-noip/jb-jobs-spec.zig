const reqs = @import("rq-reqs-make.zig"); pub const name = "dn-dyna-noip"; pub const hint = " - put username:password of the No-IP DDNS key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "dynupdate.no-ip.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "setz", .meth = .get, .help = "hostname addr", .argn = 2, .urlz = "https://{{c.host}}/nic/update?hostname={{1}}&myip={{2}}", .live = true }, .{ .name = "autz", .meth = .get, .help = "hostname", .argn = 1, .urlz = "https://{{c.host}}/nic/update?hostname={{1}}", .live = true } };
