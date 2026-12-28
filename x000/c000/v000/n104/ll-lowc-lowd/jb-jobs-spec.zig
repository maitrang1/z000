const reqs = @import("rq-reqs-make.zig"); pub const name = "ll-lowc-lowd"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "conf", .meth = .emit, .help = "name titl", .argn = 2, .body = "name: {{1}}\nlowdefy: 4.0.0\npages:\n  - id: home\n    type: PageHeaderMenu\n    properties:\n      title: {{2}}\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .body = "npx lowdefy@4 dev\n", .kind = .text } };
