const reqs = @import("rq-reqs-make.zig"); pub const name = "us-user-scal"; pub const hint = " - put a Scalekit access token from /oauth/token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/organizations?page_size=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/organizations", .pick = "organizations[].id" }, .{ .name = "getz", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/api/v1/organizations/{{1}}" } };
