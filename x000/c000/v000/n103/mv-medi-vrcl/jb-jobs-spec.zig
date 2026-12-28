const reqs = @import("rq-reqs-make.zig"); pub const name = "mv-medi-vrcl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" }, .{ .name = "size", .meth = .get, .help = "image-url width out-file", .argn = 3, .urlz = "https://{{c.hosn}}/_vercel/image?url={{1}}&w={{2}}&q=75", .save = 3 } };
