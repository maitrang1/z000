const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-cont-kstc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "dirz", "." }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "git -C {{c.dirz}} status --short" }, .{ .name = "list", .meth = .exec, .body = "git -C {{c.dirz}} ls-files content src/content" } };
