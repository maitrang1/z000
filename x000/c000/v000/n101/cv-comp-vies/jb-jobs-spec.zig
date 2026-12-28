const reqs = @import("rq-reqs-make.zig"); pub const name = "cv-comp-vies"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "ec.europa.eu" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/taxation_customs/vies/rest-api/check-status", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "land numb", .argn = 2, .urlz = "https://{{c.host}}/taxation_customs/vies/rest-api/ms/{{1}}/vat/{{2}}" } };
