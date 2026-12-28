const reqs = @import("rq-reqs-make.zig"); pub const name = "vv-vide-vdvo"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "www.videvo.net" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "query", .argn = 1, .body = "https://www.videvo.net/search/{{1}}/\n", .kind = .text }, .{ .name = "chek", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
