const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-sess-sstk"; pub const hint = " - put email:access_token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.sessionstack.com" }, .{ "webs", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/websites/{{c.webs}}/sessions", .pick = "sessions[]" } };
