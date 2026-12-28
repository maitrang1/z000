const reqs = @import("rq-reqs-make.zig"); pub const name = "du-dict-unih"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.unicode.org/Public/UCD/latest/ucd/ReadMe.txt", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://www.unicode.org/Public/UCD/latest/ucd/Unihan.zip", .save = 1 }, .{ .name = "look", .meth = .get, .help = "char", .argn = 1, .urlz = "https://www.unicode.org/cgi-bin/GetUnihanData.pl?codepoint={{1}}" } };
