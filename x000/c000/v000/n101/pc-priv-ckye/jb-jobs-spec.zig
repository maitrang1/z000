const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-priv-ckye"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://cdn-cookieyes.com/client_data/{{c.site}}/script.js", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "<script id=\"cookieyes\" type=\"text/javascript\" src=\"https://cdn-cookieyes.com/client_data/{{c.site}}/script.js\"></script>\n", .kind = .text }, .{ .name = "chek", .meth = .exec, .help = "link", .argn = 1, .body = "curl\n-fsSL\n--\n{{1}}", .kind = .text } };
