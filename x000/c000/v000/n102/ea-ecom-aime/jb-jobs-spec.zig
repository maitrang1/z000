const reqs = @import("rq-reqs-make.zig"); pub const name = "ea-ecom-aime"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:8000" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/jsonapi", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/jsonapi/product", .pick = "data[].attributes.product.label" }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://{{c.host}}/jsonapi/product?id={{1}}" } };
