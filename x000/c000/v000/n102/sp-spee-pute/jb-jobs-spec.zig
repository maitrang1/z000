const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-spee-pute"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://js.puter.com/v2/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "link", .argn = 1, .urlz = "<script src=\"https://js.puter.com/v2/\"></script><script>puter.ai.speech2txt(\"{{1}}\").then(r=>document.body.textContent=r.text||r)</script>\\n" } };
