const reqs = @import("rq-reqs-make.zig"); pub const name = "hh-hlth-hapi"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://hapi.fhir.org/baseR4/metadata?_summary=true&_format=json", .say = "up" }, .{ .name = "find", .meth = .get, .help = "type name", .argn = 2, .urlz = "https://hapi.fhir.org/baseR4/{{1}}?name={{2}}&_count=10&_format=json" }, .{ .name = "getz", .meth = .get, .help = "type iden", .argn = 2, .urlz = "https://hapi.fhir.org/baseR4/{{1}}/{{2}}?_format=json" } };
