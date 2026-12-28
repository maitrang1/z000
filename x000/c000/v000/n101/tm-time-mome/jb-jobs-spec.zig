const reqs = @import("rq-reqs-make.zig"); pub const name = "tm-time-mome"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "zone", .argn = 1, .body = "const moment = require(\"moment-timezone\");\nconsole.log(moment().tz(\"{{1}}\").format());\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "file", .argn = 1, .body = "npm install moment-timezone && node \"{{1}}\"\n", .kind = .text } };
