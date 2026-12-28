const reqs = @import("rq-reqs-make.zig"); pub const name = "ca-cicd-appc"; pub const hint = " - put an Appcircle API access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.appcircle.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/build/v2/profiles", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/build/v2/profiles", .pick = "[].name" }, .{ .name = "brnc", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/build/v2/profiles/{{1}}/branches" } };
