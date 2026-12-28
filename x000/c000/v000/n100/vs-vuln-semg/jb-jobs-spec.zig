const reqs = @import("rq-reqs-make.zig"); pub const name = "vs-vuln-semg"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "semgrep\n--version", .kind = .text }, .{ .name = "scan", .meth = .exec, .help = "path", .argn = 1, .body = "semgrep\nscan\n--config\nauto\n--json\n{{1}}", .kind = .text } };
