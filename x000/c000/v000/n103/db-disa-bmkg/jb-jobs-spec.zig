const reqs = @import("rq-reqs-make.zig"); pub const name = "db-disa-bmkg"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "data.bmkg.go.id" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/DataMKG/TEWS/autogempa.json", .say = "up" }, .{ .name = "last", .meth = .get, .urlz = "https://{{c.host}}/DataMKG/TEWS/autogempa.json", .pick = "Infogempa.gempa" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/DataMKG/TEWS/gempaterkini.json", .pick = "Infogempa.gempa" }, .{ .name = "felt", .meth = .get, .urlz = "https://{{c.host}}/DataMKG/TEWS/gempadirasakan.json", .pick = "Infogempa.gempa" } };
