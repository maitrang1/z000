const reqs = @import("rq-reqs-make.zig"); pub const name = "hh-hook-hook"; pub const hint = " - put the Hook0 service token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.hook0.com" }, .{ "appz", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/event_types?application_id={{c.appz}}", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/events?application_id={{c.appz}}" }, .{ .name = "subs", .meth = .get, .urlz = "https://{{c.host}}/api/v1/subscriptions?application_id={{c.appz}}" } };
