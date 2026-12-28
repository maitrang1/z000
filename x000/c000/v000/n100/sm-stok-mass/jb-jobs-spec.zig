const reqs = @import("rq-reqs-make.zig"); pub const name = "sm-stok-mass"; pub const hint = " - put a Massive API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.massive.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/marketstatus/now", .say = "up" }, .{ .name = "prev", .meth = .get, .help = "ticker", .argn = 1, .urlz = "https://{{c.host}}/v2/aggs/ticker/{{1}}/prev", .pick = "results" }, .{ .name = "rang", .meth = .get, .help = "ticker from to", .argn = 3, .urlz = "https://{{c.host}}/v2/aggs/ticker/{{1}}/range/1/day/{{2}}/{{3}}", .pick = "results" } };
