const reqs = @import("rq-reqs-make.zig"); pub const name = "cg-cdnz-gitq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githack.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/", .say = "up" }, .{ .name = "link", .meth = .emit, .help = "ownr repo refz path", .argn = 4, .body = "https://raw.githack.com/{{1}}/{{2}}/{{3}}/{{4}}\n", .kind = .text }, .{ .name = "prod", .meth = .emit, .help = "ownr repo hash path", .argn = 4, .body = "https://rawcdn.githack.com/{{1}}/{{2}}/{{3}}/{{4}}\n", .kind = .text } };
