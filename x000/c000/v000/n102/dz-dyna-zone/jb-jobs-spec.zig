const reqs = @import("rq-reqs-make.zig"); pub const name = "dz-dyna-zone"; pub const hint = " - put the ZoneEdit user and token as USER:TOKEN in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "doma", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "host\n{{c.doma}}", .kind = .text, .say = "up" }, .{ .name = "putz", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://dynamic.zoneedit.com/auth/dynamic.html?host={{c.doma}}&dnsto={{1}}", .live = true } };
