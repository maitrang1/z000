const reqs = @import("rq-reqs-make.zig"); pub const name = "mi-movi-iarc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "archive.org" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/metadata/night_of_the_living_dead", .say = "up" }, .{ .name = "find", .meth = .get, .help = "text", .argn = 1, .urlz = "https://{{c.host}}/advancedsearch.php?q=title%3A%28{{1}}%29+AND+mediatype%3Amovies&fl%5B%5D=identifier&rows=10&output=json", .pick = "response.docs[].identifier" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/metadata/{{1}}" } };
