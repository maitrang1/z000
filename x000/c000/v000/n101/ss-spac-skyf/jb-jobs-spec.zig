const reqs = @import("rq-reqs-make.zig"); pub const name = "ss-spac-skyf"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "name", .argn = 1, .body = "from skyfield.api import load\nts = load.timescale()\neph = load(\"de421.bsp\")\nprint(eph[\"earth\"].at(ts.now()).observe(eph[\"{{1}}\"]).radec())\n", .kind = .text } };
