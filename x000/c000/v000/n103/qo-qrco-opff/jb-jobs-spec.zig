const reqs = @import("rq-reqs-make.zig"); pub const name = "qo-qrco-opff"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "world.openpetfoodfacts.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/search?page_size=1", .say = "up" }, .{ .name = "prod", .meth = .get, .help = "barcode", .argn = 1, .urlz = "https://{{c.host}}/api/v2/product/{{1}}", .pick = "product.product_name" } };
