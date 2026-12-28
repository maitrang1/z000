const reqs = @import("rq-reqs-make.zig"); pub const name = "ch-cale-hubs"; pub const hint = " - put a HubSpot private app token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.hubapi.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/scheduler/v3/meetings/meeting-links?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/scheduler/v3/meetings/meeting-links" }, .{ .name = "info", .meth = .get, .help = "slug", .argn = 1, .urlz = "https://{{c.host}}/scheduler/v3/meetings/meeting-links/book/{{1}}" } };
