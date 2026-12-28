const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-cdnz-font"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "fonts.googleapis.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/css2?family=Roboto", .say = "up" }, .{ .name = "cssz", .meth = .get, .help = "fmly", .argn = 1, .urlz = "https://{{c.host}}/css2?family={{1}}&display=swap" }, .{ .name = "tagz", .meth = .emit, .help = "fmly", .argn = 1, .body = "<link rel=\"stylesheet\" href=\"https://fonts.googleapis.com/css2?family={{1}}&display=swap\">\n", .kind = .text } };
