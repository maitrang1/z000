const reqs = @import("rq-reqs-make.zig"); pub const name = "sm-subd-mooo"; pub const hint = " - put the afraid.org dynamic update token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://freedns.afraid.org/", .say = "up" }, .{ .name = "updt", .meth = .get, .urlz = "https://freedns.afraid.org/dynamic/update.php?{{k}}", .say = "sent", .live = true } };
