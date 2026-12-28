const reqs = @import("rq-reqs-make.zig"); pub const name = "cs-cdnz-stel"; pub const hint = " - put a Stellate purge token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "admin.stellate.co" }, .{ "serv", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "stellate-token", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "purg", .meth = .post, .urlz = "https://{{c.host}}/{{c.serv}}", .body = "{\"query\":\"mutation { _purgeAll }\"}", .kind = .json, .live = true } };
