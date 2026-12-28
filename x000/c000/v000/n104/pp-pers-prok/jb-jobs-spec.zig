const reqs = @import("rq-reqs-make.zig"); pub const name = "pp-pers-prok"; pub const hint = " - put a Prokerala access token from /token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.prokerala.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "kund", .meth = .get, .help = "coords datetime", .argn = 2, .urlz = "https://{{c.host}}/v2/astrology/kundli?ayanamsa=1&coordinates={{1}}&datetime={{2}}" } };
