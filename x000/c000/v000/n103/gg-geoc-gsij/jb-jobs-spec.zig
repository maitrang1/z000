const reqs = @import("rq-reqs-make.zig"); pub const name = "gg-geoc-gsij"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "msearch.gsi.go.jp" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/address-search/AddressSearch?q=Tokyo", .say = "up" }, .{ .name = "find", .meth = .get, .help = "address", .argn = 1, .urlz = "https://{{c.host}}/address-search/AddressSearch?q={{1}}" } };
