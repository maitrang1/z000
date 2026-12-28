const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-stat-awar"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "push", .meth = .emit, .help = "user hosn file name", .argn = 4, .body = "curl --ssl-reqd -u \"{{1}}\" -T \"{{3}}\" \"ftp://{{2}}/{{4}}\"\n", .kind = .text }, .{ .name = "list", .meth = .emit, .help = "user hosn", .argn = 2, .body = "curl --ssl-reqd -u \"{{1}}\" \"ftp://{{2}}/\"\n", .kind = .text } };
