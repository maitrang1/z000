const reqs = @import("rq-reqs-make.zig"); pub const name = "uu-upti-uptq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "uptimetoolbox.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" }, .{ .name = "link", .meth = .emit, .body = "https://uptimetoolbox.com/\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "link", .argn = 1, .body = "curl -fsS -o /dev/null -w \"%{http_code} %{time_total}s\\n\" \"{{1}}\"\n", .kind = .text } };
