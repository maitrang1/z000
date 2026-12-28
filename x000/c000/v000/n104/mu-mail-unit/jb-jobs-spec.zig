const reqs = @import("rq-reqs-make.zig"); pub const name = "mu-mail-unit"; pub const hint = " - put the Unitpost API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "from", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.unitpost.com/domains", .say = "up" }, .{ .name = "send", .meth = .post, .help = "addr subj text", .argn = 3, .urlz = "https://api.unitpost.com/emails", .body = "{\"from\":\"{{c.from}}\",\"to\":\"{{1}}\",\"subject\":\"{{2}}\",\"text\":\"{{3}}\"}", .kind = .json, .pick = "id", .live = true } };
