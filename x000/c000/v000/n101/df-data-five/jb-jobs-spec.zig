const reqs = @import("rq-reqs-make.zig"); pub const name = "df-data-five"; pub const hint = " - put \"api_key:api_secret\" from Fivetran in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.fivetran.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/account/info", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/connections" }, .{ .name = "sync", .meth = .post, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/v1/connections/{{1}}/sync", .body = "{\"force\":false}", .kind = .json, .pick = "message", .live = true } };
