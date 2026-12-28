const reqs = @import("rq-reqs-make.zig"); pub const name = "ho-hlth-ofda"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "api.fda.gov" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/drug/label.json?limit=1", .say = "up" }, .{ .name = "drug", .meth = .get, .help = "brand", .argn = 1, .urlz = "https://{{c.host}}/drug/label.json?search=openfda.brand_name:{{1}}&limit=1", .pick = "results[].indications_and_usage" }, .{ .name = "recl", .meth = .get, .urlz = "https://{{c.host}}/food/enforcement.json?sort=report_date:desc&limit=10", .pick = "results[].product_description" } };
