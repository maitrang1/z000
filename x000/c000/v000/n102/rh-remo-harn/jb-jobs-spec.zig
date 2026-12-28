const reqs = @import("rq-reqs-make.zig"); pub const name = "rh-remo-harn"; pub const hint = " - put the Harness API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "acct", "" }, .{ "orgz", "default" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "x-api-key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://app.harness.io/ng/api/user/currentUser?accountIdentifier={{c.acct}}", .say = "up" }, .{ .name = "list", .meth = .get, .help = "envz", .argn = 1, .urlz = "https://app.harness.io/cf/admin/features?accountIdentifier={{c.acct}}&orgIdentifier={{c.orgz}}&projectIdentifier={{c.proj}}&environmentIdentifier={{1}}", .pick = "features[]" } };
