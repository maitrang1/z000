const reqs = @import("rq-reqs-make.zig"); pub const name = "da-data-acti"; pub const hint = " - put the Activepieces API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "cloud.activepieces.com" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/flags", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/flows?projectId={{c.proj}}", .pick = "data[]" }, .{ .name = "runz", .meth = .post, .help = "tokn json", .argn = 2, .urlz = "https://{{c.host}}/api/v1/webhooks/{{1}}", .body = "{{j2}}", .kind = .json, .live = true } };
