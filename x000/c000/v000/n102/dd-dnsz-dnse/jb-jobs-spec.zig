const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-dnsz-dnse"; pub const hint = " - put the DNSExit dynamic update password in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "doma", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "host\n{{c.doma}}", .kind = .text, .say = "up" }, .{ .name = "putz", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.dnsexit.com/dns/ud/?apikey={{k}}&host={{c.doma}}&ip={{1}}", .live = true } };
