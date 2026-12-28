const reqs = @import("rq-reqs-make.zig"); pub const name = "vp-vehi-pyth"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "code", .meth = .emit, .help = "cmnd", .argn = 1, .body = "import obd\nconn = obd.OBD()\nprint(conn.query(obd.commands[\"{{1}}\"]).value)\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "file", .argn = 1, .body = "python \"{{1}}\"\n", .kind = .text } };
