const reqs = @import("rq-reqs-make.zig"); pub const name = "us-user-spre"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "site", .argn = 1, .body = "<script defer data-site=\"{{1}}\" src=\"https://spreelytics.com/script.js\"></script>\n", .kind = .text } };
