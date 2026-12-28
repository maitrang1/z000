const reqs = @import("rq-reqs-make.zig"); pub const name = "sc-stat-cheq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "comd", .meth = .emit, .help = "link", .argn = 1, .body = "curl -fsS -o /dev/null -w \"%{http_code} %{time_total}s\\n\" \"{{1}}\"\n", .kind = .text }, .{ .name = "link", .meth = .emit, .help = "slug", .argn = 1, .body = "https://checkmeup.com/{{1}}\n", .kind = .text } };
