const reqs = @import("rq-reqs-make.zig"); pub const name = "fn-font-nerd"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest", .pick = "tag_name" }, .{ .name = "list", .meth = .get, .urlz = "https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest", .pick = "assets[].name" }, .{ .name = "getz", .meth = .get, .help = "name out.", .argn = 2, .urlz = "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/{{1}}.zip", .save = 2 } };
