const reqs = @import("rq-reqs-make.zig"); pub const name = "sa-serv-ampt"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "ampt --version" }, .{ .name = "depl", .meth = .exec, .body = "ampt deploy", .live = true } };
