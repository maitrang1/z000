const reqs = @import("rq-reqs-make.zig"); pub const name = "ph-prox-hide"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.ipify.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/?format=json", .say = "up" }, .{ .name = "whoz", .meth = .get, .urlz = "https://{{c.host}}/?format=json", .pick = "ip" }, .{ .name = "comd", .meth = .emit, .help = "serv", .argn = 1, .body = "sudo hide.me connect {{1}}\n", .kind = .text } };
