const reqs = @import("rq-reqs-make.zig"); pub const name = "ub-urls-blnk"; pub const hint = " - put a BL.INK access token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "app.bl.ink" }, .{ "domn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v4/organizations", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v4/{{c.domn}}/links" }, .{ .name = "make", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/api/v4/{{c.domn}}/links", .body = "{\"url\":\"{{1}}\"}", .kind = .json, .live = true } };
