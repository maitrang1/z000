const reqs = @import("rq-reqs-make.zig"); pub const name = "dn-dnsz-name"; pub const hint = " - put the domain dynamic DNS password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "doma", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "host\n-t\nNS\n{{c.doma}}", .kind = .text, .say = "up" }, .{ .name = "look", .meth = .exec, .help = "name", .argn = 1, .body = "host\n{{1}}.{{c.doma}}", .kind = .text }, .{ .name = "putz", .meth = .get, .help = "name addr", .argn = 2, .urlz = "https://dynamicdns.park-your-domain.com/update?host={{1}}&domain={{c.doma}}&password={{k}}&ip={{2}}", .live = true } };
