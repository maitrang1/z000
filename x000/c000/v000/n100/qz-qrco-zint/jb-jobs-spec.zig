const reqs = @import("rq-reqs-make.zig"); pub const name = "qz-qrco-zint"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "zint" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "qrco", .meth = .exec, .help = "text out-file", .argn = 2, .body = "{{c.tool}} --barcode=58 --data={{1}} --output={{2}}", .live = true }, .{ .name = "code", .meth = .exec, .help = "text out-file", .argn = 2, .body = "{{c.tool}} --barcode=20 --data={{1}} --output={{2}}", .live = true } };
