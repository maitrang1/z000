const reqs = @import("rq-reqs-make.zig"); pub const name = "hf-holi-feri"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.boostr.cl" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/feriados/en.json", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/feriados/en.json", .pick = "data[].title" } };
