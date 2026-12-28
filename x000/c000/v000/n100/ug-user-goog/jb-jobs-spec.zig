const reqs = @import("rq-reqs-make.zig"); pub const name = "ug-user-goog"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "clid", "" }, .{ "redi", "http://127.0.0.1:8765" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://accounts.google.com/.well-known/openid-configuration", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "https://accounts.google.com/o/oauth2/v2/auth?client_id={{c.clid}}&redirect_uri={{c.redi}}&response_type=id_token&scope=openid%20email&nonce={{now}}\n", .kind = .text }, .{ .name = "chek", .meth = .get, .help = "tokn", .argn = 1, .urlz = "https://oauth2.googleapis.com/tokeninfo?id_token={{1}}" } };
