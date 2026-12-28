const reqs = @import("rq-reqs-make.zig"); pub const name = "sh-sess-howu"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://howuku.com/", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "<script src=\"https://cdn.howuku.com/js/track.js\" data-key=\"{{c.proj}}\" async></script>\n", .kind = .text } };
