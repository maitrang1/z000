const reqs = @import("rq-reqs-make.zig"); pub const name = "dj-disa-jmaz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.data.jma.go.jp/developer/xml/feed/eqvol.xml", .say = "up" }, .{ .name = "quak", .meth = .get, .urlz = "https://www.data.jma.go.jp/developer/xml/feed/eqvol.xml" }, .{ .name = "list", .meth = .get, .urlz = "https://www.jma.go.jp/bosai/quake/data/list.json" } };
