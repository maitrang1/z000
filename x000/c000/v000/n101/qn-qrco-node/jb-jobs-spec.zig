const reqs = @import("rq-reqs-make.zig"); pub const name = "qn-qrco-node"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "text outf", .argn = 2, .body = "npx qrcode -o \"{{2}}\" \"{{1}}\"\n", .kind = .text }, .{ .name = "code", .meth = .emit, .help = "text outf", .argn = 2, .body = "const QRCode = require(\"qrcode\");\nQRCode.toFile(\"{{2}}\", \"{{1}}\");\n", .kind = .text } };
