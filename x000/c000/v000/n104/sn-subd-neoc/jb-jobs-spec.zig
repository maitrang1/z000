const reqs = @import("rq-reqs-make.zig"); pub const name = "sn-subd-neoc"; pub const hint = " - put a Neocities API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "neocities.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "info", .meth = .get, .help = "name", .argn = 1, .urlz = "https://{{c.host}}/api/info?sitename={{1}}" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/list", .pick = "files[].path" }, .{ .name = "kill", .meth = .post, .help = "path", .argn = 1, .urlz = "https://{{c.host}}/api/delete", .body = "filenames%5B%5D={{1}}", .kind = .form, .live = true } };
