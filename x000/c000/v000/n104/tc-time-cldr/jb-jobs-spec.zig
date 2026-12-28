const reqs = @import("rq-reqs-make.zig"); pub const name = "tc-time-cldr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "raw.githubusercontent.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "zone", .meth = .get, .help = "locale", .argn = 1, .urlz = "https://{{c.host}}/unicode-org/cldr-json/main/cldr-json/cldr-dates-full/main/{{1}}/timeZoneNames.json" }, .{ .name = "terr", .meth = .get, .help = "locale", .argn = 1, .urlz = "https://{{c.host}}/unicode-org/cldr-json/main/cldr-json/cldr-localenames-full/main/{{1}}/territories.json" } };
