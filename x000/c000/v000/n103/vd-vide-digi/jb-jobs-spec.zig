const reqs = @import("rq-reqs-make.zig"); pub const name = "vd-vide-digi"; pub const hint = " - put teamid:developerkey of Digital Samba in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.digitalsamba.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v1/rooms?limit=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/v1/rooms", .pick = "data[].friendly_url" }, .{ .name = "make", .meth = .post, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/v1/rooms", .body = "{\"friendly_url\":\"{{1}}\"}", .kind = .json, .pick = "id", .live = true } };
