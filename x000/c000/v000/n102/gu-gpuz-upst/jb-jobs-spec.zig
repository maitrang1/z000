const reqs = @import("rq-reqs-make.zig"); pub const name = "gu-gpuz-upst"; pub const hint = " - put the Upstash Box API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v2/box", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v2/box" }, .{ .name = "runz", .meth = .post, .help = "iden cmnd", .argn = 2, .urlz = "https://{{c.host}}/v2/box/{{1}}/exec", .body = "{\"command\":[\"sh\",\"-c\",\"{{2}}\"]}", .kind = .json, .live = true } };
