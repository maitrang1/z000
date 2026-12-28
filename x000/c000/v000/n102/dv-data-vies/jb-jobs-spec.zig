const reqs = @import("rq-reqs-make.zig"); pub const name = "dv-data-vies"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ec.europa.eu/taxation_customs/vies/rest-api/check-status", .say = "up" }, .{ .name = "chek", .meth = .get, .help = "ctry numb", .argn = 2, .urlz = "https://ec.europa.eu/taxation_customs/vies/rest-api/ms/{{1}}/vat/{{2}}" } };
