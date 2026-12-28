const reqs = @import("rq-reqs-make.zig"); pub const name = "dc-data-chek"; pub const hint = " - put a CheckThatPhone API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.checkthatphone.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/account", .say = "up" }, .{ .name = "fone", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/v1/lookup?phone={{1}}" } };
