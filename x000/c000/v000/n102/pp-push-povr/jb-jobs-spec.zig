const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-push-povr"; pub const hint = " - put the Pushover app token and user key as TOKEN:USER in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .post, .urlz = "https://api.pushover.net/1/users/validate.json", .body = "token={{k1}}&user={{k2}}", .kind = .form, .say = "up" }, .{ .name = "send", .meth = .post, .help = "text", .argn = 1, .urlz = "https://api.pushover.net/1/messages.json", .body = "token={{k1}}&user={{k2}}&message={{1}}", .kind = .form, .say = "sent", .live = true } };
