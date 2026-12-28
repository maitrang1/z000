const reqs = @import("rq-reqs-make.zig"); pub const name = "fi-file-imgr"; pub const hint = " - put an Imgur client id in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.imgur.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Client-ID {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "info", .meth = .get, .help = "id", .argn = 1, .urlz = "https://{{c.host}}/3/image/{{1}}", .pick = "data.link" }, .{ .name = "send", .meth = .post, .help = "link", .argn = 1, .urlz = "https://{{c.host}}/3/image", .body = "image={{1}}&type=url", .kind = .form, .live = true }, .{ .name = "kill", .meth = .delete, .help = "hash", .argn = 1, .urlz = "https://{{c.host}}/3/image/{{1}}", .live = true } };
