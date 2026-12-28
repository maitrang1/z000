const reqs = @import("rq-reqs-make.zig"); pub const name = "vc-voic-cmbt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.callmebot.com" }, .{ "user", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "call", .meth = .get, .help = "text", .argn = 1, .urlz = "https://api.callmebot.com/start.php?user=@{{c.user}}&text={{1}}&lang=en-US-Standard-B", .live = true, .say = "sent" } };
