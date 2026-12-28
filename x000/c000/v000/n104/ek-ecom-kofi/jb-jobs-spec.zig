const reqs = @import("rq-reqs-make.zig"); pub const name = "ek-ecom-kofi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "name", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ko-fi.com/", .say = "up" }, .{ .name = "shop", .meth = .emit, .body = "https://ko-fi.com/{{c.name}}/shop", .kind = .text } };
