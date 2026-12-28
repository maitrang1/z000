const reqs = @import("rq-reqs-make.zig"); pub const name = "bh-book-hath"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "catalog.hathitrust.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/volumes/brief/oclc/424023.json", .say = "up" }, .{ .name = "isbn", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/api/volumes/brief/isbn/{{1}}.json" }, .{ .name = "oclc", .meth = .get, .help = "numb", .argn = 1, .urlz = "https://{{c.host}}/api/volumes/brief/oclc/{{1}}.json" } };
