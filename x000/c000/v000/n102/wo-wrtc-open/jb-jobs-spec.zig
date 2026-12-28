const reqs = @import("rq-reqs-make.zig"); pub const name = "wo-wrtc-open"; pub const hint = " - put the Metered TURN API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.metered.ca/tools/openrelay/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/turn/credentials?apiKey={{k}}" } };
