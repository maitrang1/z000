const reqs = @import("rq-reqs-make.zig"); pub const name = "bg-book-gall"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://gallica.bnf.fr/SRU?operation=searchRetrieve&query=dc.title+all+%22paris%22&maximumRecords=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "word", .argn = 1, .urlz = "https://gallica.bnf.fr/SRU?operation=searchRetrieve&query=dc.title+all+%22{{1}}%22&maximumRecords=20" }, .{ .name = "pagz", .meth = .get, .help = "arkz", .argn = 1, .urlz = "https://gallica.bnf.fr/services/OAIRecord?ark={{1}}" } };
