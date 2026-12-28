const reqs = @import("rq-reqs-make.zig"); pub const name = "pc-priv-comp"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/wp-json/complianz/v1/banner", .say = "up" }, .{ .name = "make", .meth = .exec, .help = "path", .argn = 1, .body = "wp\nplugin\ninstall\ncomplianz-gdpr\n--activate\n--path={{1}}", .kind = .text, .say = "installed", .live = true } };
