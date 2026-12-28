const reqs = @import("rq-reqs-make.zig"); pub const name = "bd-book-dnbz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "services.dnb.de" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/sru/dnb?version=1.1&operation=explain", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/sru/dnb?version=1.1&operation=searchRetrieve&query={{1}}&maximumRecords=10" }, .{ .name = "isbn", .meth = .get, .help = "isbn", .argn = 1, .urlz = "https://{{c.host}}/sru/dnb?version=1.1&operation=searchRetrieve&query=num%3D{{1}}" } };
