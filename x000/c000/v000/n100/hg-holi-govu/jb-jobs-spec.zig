const reqs = @import("rq-reqs-make.zig"); pub const name = "hg-holi-govu"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.gov.uk/bank-holidays.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://www.gov.uk/bank-holidays.json", .pick = "england-and-wales.events[]" }, .{ .name = "scot", .meth = .get, .urlz = "https://www.gov.uk/bank-holidays.json", .pick = "scotland.events[]" } };
