const reqs = @import("rq-reqs-make.zig"); pub const name = "qo-qrco-offz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "world.openfoodfacts.org" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/v2/product/3017620422003?fields=code", .say = "up" }, .{ .name = "getz", .meth = .get, .help = "barcode", .argn = 1, .urlz = "https://{{c.host}}/api/v2/product/{{1}}?fields=product_name,brands", .pick = "product" } };
