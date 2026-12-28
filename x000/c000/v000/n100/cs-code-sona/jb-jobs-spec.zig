const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-code-sona"; pub const hint = " - put a user token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "sonarcloud.io" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/authentication/validate", .say = "up" }, .{ .name = "gate", .meth = .get, .urlz = "https://{{c.host}}/api/qualitygates/project_status?projectKey={{c.proj}}", .pick = "projectStatus.status" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/issues/search?componentKeys={{c.proj}}&ps=20", .pick = "issues[].message" } };
