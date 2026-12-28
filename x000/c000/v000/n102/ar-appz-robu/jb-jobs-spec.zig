const reqs = @import("rq-reqs-make.zig"); pub const name = "ar-appz-robu"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "kubectl\nget\npods\n-l\napp=robusta-runner\n-A", .kind = .text }, .{ .name = "logz", .meth = .exec, .help = "nspc", .argn = 1, .body = "kubectl\nlogs\n-n\n{{1}}\n-l\napp=robusta-runner\n--tail=100", .kind = .text } };
