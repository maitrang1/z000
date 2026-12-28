const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-code-lost"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "conf", .meth = .emit, .help = "link", .argn = 1, .body = "module.exports = {\n  pageShots: {pages: [{path: \"/\", name: \"home\"}], baseUrl: \"{{1}}\"},\n  generateOnly: true,\n  failOnDifference: true,\n};\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .body = "npx lost-pixel\n", .kind = .text } };
