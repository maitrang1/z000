const reqs = @import("rq-reqs-make.zig"); pub const name = "vw-vide-webx"; pub const hint = " - put a Webex access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "webexapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/people/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/meetings" }, .{ .name = "make", .meth = .post, .help = "titl from toat", .argn = 3, .urlz = "https://{{c.host}}/v1/meetings", .body = "{\"title\":\"{{1}}\",\"start\":\"{{2}}\",\"end\":\"{{3}}\"}", .kind = .json, .pick = "webLink", .live = true } };
