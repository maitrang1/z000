const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-priv-conc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "site", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.concord.tech/", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "<script src=\"https://cdn.concord.tech/{{c.site}}.js\" async></script>\n", .kind = .text } };
