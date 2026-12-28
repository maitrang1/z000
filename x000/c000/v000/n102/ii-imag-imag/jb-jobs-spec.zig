const reqs = @import("rq-reqs-make.zig"); pub const name = "ii-imag-imag"; pub const hint = " - put the Imagga key and secret as KEY:SECRET in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.imagga.com/v2/usage", .say = "up" }, .{ .name = "tags", .meth = .get, .help = "link", .argn = 1, .urlz = "https://api.imagga.com/v2/tags?image_url={{1}}", .pick = "result.tags[]" }, .{ .name = "colr", .meth = .get, .help = "link", .argn = 1, .urlz = "https://api.imagga.com/v2/colors?image_url={{1}}", .pick = "result.colors" } };
