const reqs = @import("rq-reqs-make.zig"); pub const name = "ms-medi-squo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .body = "https://squoosh.app/\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "srcz", .argn = 1, .body = "npx @squoosh/cli --webp auto \"{{1}}\"\n", .kind = .text } };
