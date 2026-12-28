const reqs = @import("rq-reqs-make.zig"); pub const name = "ue-user-entr"; pub const hint = " - put a Microsoft Graph access token for the external tenant in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "graph.microsoft.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1.0/users?$top=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1.0/users?$top=20", .pick = "value[].userPrincipalName" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1.0/users/{{1}}" } };
