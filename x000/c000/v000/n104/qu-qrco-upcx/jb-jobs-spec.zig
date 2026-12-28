const reqs = @import("rq-reqs-make.zig"); pub const name = "qu-qrco-upcx"; pub const hint = " - put the Upcify API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://upcify.com/", .say = "up" }, .{ .name = "open", .meth = .emit, .body = "https://upcify.com/", .kind = .text } };
