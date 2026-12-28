const reqs = @import("rq-reqs-make.zig"); pub const name = "vy-vide-ytdl"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "yt-dlp\n--version", .kind = .text }, .{ .name = "info", .meth = .exec, .help = "link", .argn = 1, .body = "yt-dlp\n-J\n--no-playlist\n--\n{{1}}", .kind = .text }, .{ .name = "getz", .meth = .exec, .help = "link path", .argn = 2, .body = "yt-dlp\n--no-playlist\n--no-overwrites\n-P\n{{2}}\n--\n{{1}}", .kind = .text, .say = "saved", .live = true } };
