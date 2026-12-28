const reqs = @import("rq-reqs-make.zig"); pub const name = "sk-stok-kenn"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "mba.tuck.dartmouth.edu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/pages/faculty/ken.french/data_library.html", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "name outf", .argn = 2, .urlz = "https://{{c.host}}/pages/faculty/ken.french/ftp/{{1}}_CSV.zip", .save = 2 } };
