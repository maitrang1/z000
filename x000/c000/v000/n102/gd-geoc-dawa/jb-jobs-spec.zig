const reqs = @import("rq-reqs-make.zig"); pub const name = "gd-geoc-dawa"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.dataforsyningen.dk/adresser/autocomplete?q=odense&per_side=1", .say = "up" }, .{ .name = "find", .meth = .get, .help = "addr", .argn = 1, .urlz = "https://api.dataforsyningen.dk/adresser?q={{1}}&per_side=10&struktur=mini" }, .{ .name = "revz", .meth = .get, .help = "long latt", .argn = 2, .urlz = "https://api.dataforsyningen.dk/adgangsadresser/reverse?x={{1}}&y={{2}}&struktur=mini" } };
