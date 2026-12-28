const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-file-filq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "file", .argn = 1, .body = "Upload {{1}} at https://file.cafe/ (kept 7 days)\n", .kind = .text }, .{ .name = "summ", .meth = .emit, .help = "file", .argn = 1, .body = "sha256sum \"{{1}}\"\n", .kind = .text } };
