const reqs = @import("rq-reqs-make.zig"); pub const name = "ct-code-triv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "fsys", .meth = .emit, .help = "path", .argn = 1, .body = "trivy fs --scanners vuln,secret,misconfig \"{{1}}\"\n", .kind = .text }, .{ .name = "imag", .meth = .emit, .help = "name", .argn = 1, .body = "trivy image --severity HIGH,CRITICAL \"{{1}}\"\n", .kind = .text } };
