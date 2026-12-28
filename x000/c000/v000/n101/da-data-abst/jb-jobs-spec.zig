const reqs = @import("rq-reqs-make.zig"); pub const name = "da-data-abst"; pub const hint = " - put \"emailkey:phonekey\" from Abstract API in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "emailvalidation.abstractapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/?api_key={{k1}}&email=test@example.com", .say = "up" }, .{ .name = "mail", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/v1/?api_key={{k1}}&email={{1}}" }, .{ .name = "fone", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://phonevalidation.abstractapi.com/v1/?api_key={{k2}}&phone={{1}}" } };
