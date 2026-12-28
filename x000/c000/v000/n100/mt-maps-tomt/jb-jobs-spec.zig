const reqs = @import("rq-reqs-make.zig"); pub const name = "mt-maps-tomt"; pub const hint = " - put a TomTom API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.tomtom.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/map/1/tile/basic/main/0/0/0.png?key={{k}}", .say = "up" }, .{ .name = "tile", .meth = .get, .help = "zoom xpos ypos out-file", .argn = 4, .urlz = "https://{{c.host}}/map/1/tile/basic/main/{{1}}/{{2}}/{{3}}.png?key={{k}}", .save = 4 } };
