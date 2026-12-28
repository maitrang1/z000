const reqs = @import("rq-reqs-make.zig"); pub const name = "fo-frau-otxz"; pub const hint = " - put an OTX API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "otx.alienvault.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-otx-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/users/me", .say = "up" }, .{ .name = "addr", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://{{c.host}}/api/v1/indicators/IPv4/{{1}}/general", .pick = "pulse_info.count" }, .{ .name = "dmns", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/indicators/domain/{{1}}/general", .pick = "pulse_info.count" } };
