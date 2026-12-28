const reqs = @import("rq-reqs-make.zig"); pub const name = "fg-file-gote"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "127.0.0.1:3000" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/health", .say = "up" }, .{ .name = "html", .meth = .emit, .help = "file dest", .argn = 2, .body = "curl -fsS -F files=@{{1}} http://{{c.host}}/forms/chromium/convert/html -o {{2}}\n", .kind = .text }, .{ .name = "link", .meth = .emit, .help = "link dest", .argn = 2, .body = "curl -fsS -F url={{1}} http://{{c.host}}/forms/chromium/convert/url -o {{2}}\n", .kind = .text } };
