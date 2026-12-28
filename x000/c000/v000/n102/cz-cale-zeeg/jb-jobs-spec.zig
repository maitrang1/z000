const reqs = @import("rq-reqs-make.zig"); pub const name = "cz-cale-zeeg"; pub const hint = " - put a Zeeg API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.zeeg.me" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/users/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/scheduled_events" }, .{ .name = "type", .meth = .get, .urlz = "https://{{c.host}}/v2/event_types" } };
