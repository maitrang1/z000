const reqs = @import("rq-reqs-make.zig"); pub const name = "fu-font-usem"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "usemodify.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "font-slug", .argn = 1, .body = "https://usemodify.com/fonts/{{1}}/\n", .kind = .text }, .{ .name = "chek", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
