const reqs = @import("rq-reqs-make.zig"); pub const name = "bs-buil-snap"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "snapcraft" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "make", .meth = .exec, .body = "{{c.tool}} remote-build --launchpad-accept-public-upload", .live = true } };
