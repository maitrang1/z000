const reqs = @import("rq-reqs-make.zig"); pub const name = "sd-subd-dynu"; pub const hint = " - put a Dynu API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.dynu.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/dns", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/dns", .pick = "domains[].name" }, .{ .name = "make", .meth = .post, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/v2/dns", .body = "{\"name\":\"{{1}}\"}", .kind = .json, .pick = "id", .live = true } };
