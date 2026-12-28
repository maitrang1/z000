const reqs = @import("rq-reqs-make.zig"); pub const name = "fh-frau-hone"; pub const hint = " - put the http:BL access key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "tool", "getent" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} ahostsv4 {{k}}.1.0.0.127.dnsbl.httpbl.org" }, .{ .name = "chek", .meth = .exec, .help = "reversed-ip", .argn = 1, .body = "{{c.tool}} ahostsv4 {{k}}.{{1}}.dnsbl.httpbl.org" } };
