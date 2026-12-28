const reqs = @import("rq-reqs-make.zig"); pub const name = "rw-remo-wrdp"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "host user", .argn = 2, .body = "full address:s:{{1}}\r\nusername:s:{{2}}\r\nprompt for credentials:i:1\r\nauthentication level:i:2\r\nscreen mode id:i:2\r\n", .kind = .text } };
