const reqs = @import("rq-reqs-make.zig"); pub const name = "am-artx-moma"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.github.com/repos/MuseumofModernArt/collection", .pick = "full_name" }, .{ .name = "getz", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://media.githubusercontent.com/media/MuseumofModernArt/collection/main/Artists.json", .save = 1 }, .{ .name = "work", .meth = .get, .help = "out.", .argn = 1, .urlz = "https://media.githubusercontent.com/media/MuseumofModernArt/collection/main/Artworks.csv", .save = 1 } };
