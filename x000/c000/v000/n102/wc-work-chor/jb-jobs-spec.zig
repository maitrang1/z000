const reqs = @import("rq-reqs-make.zig"); pub const name = "wc-work-chor"; pub const hint = " - put a Choreo API access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "apis.choreo.dev" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://console.choreo.dev/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/devops/1.0.0/projects" } };
