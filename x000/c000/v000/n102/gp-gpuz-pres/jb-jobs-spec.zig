const reqs = @import("rq-reqs-make.zig"); pub const name = "gp-gpuz-pres"; pub const hint = " - put the Preset API token name and secret as NAME:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "content-type", "application/json" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://api.app.preset.io/v1/auth/", .body = "{\"name\":\"{{k1}}\",\"secret\":\"{{k2}}\"}", .kind = .json, .say = "up" }, .{ .name = "tokn", .meth = .post, .urlz = "https://api.app.preset.io/v1/auth/", .body = "{\"name\":\"{{k1}}\",\"secret\":\"{{k2}}\"}", .kind = .json, .pick = "payload.access_token" } };
