const reqs = @import("rq-reqs-make.zig"); pub const name = "az-auto-zapr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "hooks.zapier.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "runz", .meth = .post, .help = "hook-path data-json", .argn = 2, .urlz = "https://{{c.host}}/hooks/catch/{{p1}}/", .body = "{{j2}}", .kind = .json, .live = true } };
