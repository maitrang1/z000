const reqs = @import("rq-reqs-make.zig"); pub const name = "ek-educ-koli"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "localhost:8080" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/public/info/", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/api/public/v2/channel/" }, .{ .name = "boot", .meth = .exec, .body = "kolibri\nstart", .kind = .text } };
