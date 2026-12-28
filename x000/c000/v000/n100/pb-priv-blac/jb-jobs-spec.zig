const reqs = @import("rq-reqs-make.zig"); pub const name = "pb-priv-blac"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "npx" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "site", .argn = 1, .body = "https://themarkup.org/blacklight?url={{1}}\n", .kind = .form }, .{ .name = "scan", .meth = .exec, .help = "site", .argn = 1, .body = "{{c.tool}} --no-install blacklight-collector {{1}}", .live = true } };
