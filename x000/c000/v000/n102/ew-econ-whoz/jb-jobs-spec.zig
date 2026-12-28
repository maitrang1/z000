const reqs = @import("rq-reqs-make.zig"); pub const name = "ew-econ-whoz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://ghoapi.azureedge.net/api/Indicator?$top=1", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "indi geoz", .argn = 2, .urlz = "https://ghoapi.azureedge.net/api/{{1}}?$filter=SpatialDim%20eq%20%27{{2}}%27", .pick = "value[]" } };
