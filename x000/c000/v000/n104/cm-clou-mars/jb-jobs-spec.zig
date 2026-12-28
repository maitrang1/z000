const reqs = @import("rq-reqs-make.zig"); pub const name = "cm-clou-mars"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .body = "https://www.trae.ai/\n", .kind = .text }, .{ .name = "impo", .meth = .emit, .help = "ownr repo", .argn = 2, .body = "git clone https://github.com/{{1}}/{{2}}.git\n", .kind = .text } };
