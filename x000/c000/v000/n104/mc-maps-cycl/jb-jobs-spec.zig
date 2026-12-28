const reqs = @import("rq-reqs-make.zig"); pub const name = "mc-maps-cycl"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "a.tile-cyclosm.openstreetmap.fr" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "user-agent", "z000-cli/1.0" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "tile", .meth = .get, .help = "zoom xpos ypos out", .argn = 4, .urlz = "https://{{c.host}}/cyclosm/{{1}}/{{2}}/{{3}}.png", .save = 4 } };
