const reqs = @import("rq-reqs-make.zig"); pub const name = "wl-work-lhor"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "wf-name", .argn = 1, .body = "lhctl run \"{{1}}\"\n", .kind = .text } };
