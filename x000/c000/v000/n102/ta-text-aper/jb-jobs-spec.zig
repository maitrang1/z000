const reqs = @import("rq-reqs-make.zig"); pub const name = "ta-text-aper"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "apertium.org/apy" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://apertium.org/apy/listPairs", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://apertium.org/apy/listPairs", .pick = "responseData[]" }, .{ .name = "tran", .meth = .get, .help = "from dest text", .argn = 3, .urlz = "https://apertium.org/apy/translate?langpair={{1}}%7C{{2}}&q={{3}}", .pick = "responseData.translatedText" } };
