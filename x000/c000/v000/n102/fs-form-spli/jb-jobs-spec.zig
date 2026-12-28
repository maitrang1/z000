const reqs = @import("rq-reqs-make.zig"); pub const name = "fs-form-spli"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "form", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://splitforms.com/", .say = "up" }, .{ .name = "send", .meth = .post, .help = "mail text", .argn = 2, .urlz = "https://splitforms.com/api/submit", .body = "{\"access_key\":\"{{c.form}}\",\"email\":\"{{1}}\",\"message\":\"{{2}}\"}", .kind = .json, .say = "sent", .live = true } };
