const reqs = @import("rq-reqs-make.zig"); pub const name = "qb-qrco-bwip"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://bwipjs-api.metafloor.com/?bcid=qrcode&text=ok", .say = "up" }, .{ .name = "qrco", .meth = .get, .help = "text out.", .argn = 2, .urlz = "https://bwipjs-api.metafloor.com/?bcid=qrcode&scale=4&text={{1}}", .save = 2 }, .{ .name = "barc", .meth = .get, .help = "type text out.", .argn = 3, .urlz = "https://bwipjs-api.metafloor.com/?bcid={{1}}&scale=3&includetext&text={{2}}", .save = 3 } };
