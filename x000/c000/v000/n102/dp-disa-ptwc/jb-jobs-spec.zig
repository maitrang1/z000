const reqs = @import("rq-reqs-make.zig"); pub const name = "dp-disa-ptwc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://www.tsunami.gov/events/xml/PHEBAtom.xml", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://www.tsunami.gov/events/xml/PHEBAtom.xml" }, .{ .name = "alas", .meth = .get, .urlz = "https://www.tsunami.gov/events/xml/PAAQAtom.xml" } };
