const reqs = @import("rq-reqs-make.zig"); pub const name = "do-disa-open"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.fema.gov/api/open/v2/DisasterDeclarationsSummaries?$top=1", .say = "up" }, .{ .name = "list", .meth = .get, .help = "stat", .argn = 1, .urlz = "https://www.fema.gov/api/open/v2/DisasterDeclarationsSummaries?$filter=state%20eq%20%27{{1}}%27&$orderby=declarationDate%20desc&$top=20", .pick = "DisasterDeclarationsSummaries[]" } };
